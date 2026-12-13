// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

/// When the notice about a new upstream release shows.
enum UpstreamReleaseTests {
    static func run(_ suite: TestSuite) {
        func json(_ tag: String, url: String = "https://github.com/vorssaint/vorssaint-utils/releases/tag/v3.4.7",
                  draft: Bool = false, pre: Bool = false) -> Data {
            Data(#"{"tag_name":"\#(tag)","html_url":"\#(url)","draft":\#(draft),"prerelease":\#(pre)}"#.utf8)
        }
        typealias S = UpstreamReleaseSupport
        let release = S.release(from: json("v3.4.7"))
        suite.expect(release?.version == "3.4.7", "a stable release is read without its v")
        suite.expect(S.release(from: json("v3.4.7", draft: true)) == nil, "drafts are ignored")
        suite.expect(S.release(from: json("v3.4.7", pre: true)) == nil, "prereleases are ignored")
        suite.expect(S.release(from: json("v3.4.7-beta.1")) == nil, "a beta tag is ignored")
        suite.expect(S.release(from: Data(#"{"message":"API rate limit exceeded"}"#.utf8)) == nil, "an error body is ignored")
        suite.expect(S.release(from: json("v3.4.7", url: "http://github.com/x")) == nil, "only https")
        suite.expect(S.release(from: json("v3.4.7", url: "https://example.com/x")) == nil, "only github.com")

        guard let release else { return }
        suite.expect(S.shouldShow(release, base: "3.4.6", dismissed: nil), "newer than the base shows")
        suite.expect(!S.shouldShow(release, base: "3.4.7", dismissed: nil), "a merged release is gone")
        suite.expect(!S.shouldShow(release, base: "3.4.8", dismissed: "3.4.6"), "an older release never shows")
        suite.expect(!S.shouldShow(release, base: "3.4.6", dismissed: "3.4.7"), "a dismissed version stays hidden")
        suite.expect(S.shouldShow(release, base: "3.4.5", dismissed: "3.4.6"), "a later version shows again")
        suite.expect(!S.shouldShow(release, base: "3.4.7", dismissed: "3.4.7"), "gone once merged, whatever was dismissed")
        let next = S.Release(version: "3.4.8", pageURL: release.pageURL)
        suite.expect(S.shouldShow(next, base: "3.4.6", dismissed: "3.4.7"), "the release after a dismissed one shows")

        let now = Date(timeIntervalSince1970: 1_000_000)
        suite.expect(S.isDue(lastSuccess: nil, now: now), "nothing read yet: ask")
        suite.expect(!S.isDue(lastSuccess: now - 86_399, now: now), "once a day")
        suite.expect(S.isDue(lastSuccess: now - 86_400, now: now), "a day later: ask")

        for language in AppLanguage.allCases {
            let strings = FeatureStrings.upstreamRelease(language)
            let title = String(format: strings.title, "NAME", "3.4.7")
            suite.expect(title.contains("NAME") && title.contains("3.4.7"), "\(language) names the project and version")
            suite.expect(!strings.action.isEmpty && !strings.dismiss.isEmpty, "\(language) has its button text")
        }
    }
}
