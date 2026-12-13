// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

/// Asks GitHub once a day for the latest release of the project this fork is
/// built from, to say when there is one to merge. It never downloads anything,
/// and it is separate from the (disabled) in-app updater.
final class UpstreamReleaseService: ObservableObject {
    static let shared = UpstreamReleaseService()

    /// Set only while there is something to say.
    @Published private(set) var release: UpstreamReleaseSupport.Release?

    private var lastSuccess: Date?
    private var timer: Timer?
    private let endpoint = URL(string: "https://api.github.com/repos/vorssaint/vorssaint-utils/releases/latest")!

    func start() {
        guard timer == nil else { return }
        // Hourly, so a failed ask is retried soon; a day passes between answers.
        let timer = Timer(timeInterval: 60 * 60, repeats: true) { [weak self] _ in
            guard let self, UpstreamReleaseSupport.isDue(lastSuccess: self.lastSuccess, now: Date()) else { return }
            self.fetch()
        }
        timer.tolerance = 60 * 5
        RunLoop.main.add(timer, forMode: .common)
        self.timer = timer
        fetch()
    }

    func dismiss() {
        guard let release else { return }
        UserDefaults.standard.set(release.version, forKey: DefaultsKey.upstreamReleaseDismissed)
        self.release = nil
    }

    private func fetch() {
        var request = URLRequest(url: endpoint, timeoutInterval: 15)
        request.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
        request.setValue("Solvane", forHTTPHeaderField: "User-Agent")
        URLSession.shared.dataTask(with: request) { [weak self] data, response, _ in
            guard (response as? HTTPURLResponse)?.statusCode == 200, let data,
                  let latest = UpstreamReleaseSupport.release(from: data) else { return }
            DispatchQueue.main.async {
                guard let self else { return }
                self.lastSuccess = Date()
                let dismissed = UserDefaults.standard.string(forKey: DefaultsKey.upstreamReleaseDismissed)
                self.release = UpstreamReleaseSupport.shouldShow(latest, base: AppInfo.version,
                                                                 dismissed: dismissed) ? latest : nil
            }
        }.resume()
    }
}
