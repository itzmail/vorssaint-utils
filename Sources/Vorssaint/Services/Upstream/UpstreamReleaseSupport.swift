// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

/// Decides whether a release of the project this fork is built from is news.
enum UpstreamReleaseSupport {
    struct Release: Equatable {
        let version: String
        let pageURL: URL
    }

    /// Reads GitHub's "latest release" answer. Anything that is not a stable
    /// release with a page on github.com is nil.
    static func release(from data: Data) -> Release? {
        struct Answer: Decodable {
            let tag_name: String
            let html_url: URL
            let draft: Bool?
            let prerelease: Bool?
        }
        guard let answer = try? JSONDecoder().decode(Answer.self, from: data),
              answer.draft != true, answer.prerelease != true,
              answer.html_url.scheme == "https", answer.html_url.host == "github.com",
              let version = UpdateServiceSupport.SemanticVersion(raw: answer.tag_name),
              !version.isPrerelease
        else { return nil }
        return Release(version: version.description, pageURL: answer.html_url)
    }

    static func shouldShow(_ release: Release, base: String, dismissed: String?) -> Bool {
        release.version != dismissed && UpdateServiceSupport.isNewer(release.version, than: base)
    }

    static func isDue(lastSuccess: Date?, now: Date) -> Bool {
        guard let lastSuccess else { return true }
        return now.timeIntervalSince(lastSuccess) >= 24 * 60 * 60
    }
}
