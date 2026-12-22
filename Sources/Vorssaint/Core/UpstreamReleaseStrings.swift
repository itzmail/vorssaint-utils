// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

/// The notice about a new release of the project this fork is built from. Its
/// name is a placeholder so that rebranding leaves it alone.
struct UpstreamReleaseStrings {
    /// "%1$@ %2$@ is out": the project's name and the version.
    let title: String
    let action: String
    let dismiss: String
}

extension FeatureStrings {
    static func upstreamRelease(_ language: AppLanguage) -> UpstreamReleaseStrings {
        switch language {
        case .enUS: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ is out", action: "See release notes", dismiss: "Hide")
        case .ptBR: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ foi lançado", action: "Ver notas da versão", dismiss: "Ocultar")
        case .tr: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ yayımlandı", action: "Sürüm notlarını gör", dismiss: "Gizle")
        case .ru: return UpstreamReleaseStrings(
            title: "Вышел %1$@ %2$@", action: "Что нового", dismiss: "Скрыть")
        case .es: return UpstreamReleaseStrings(
            title: "Ya está disponible %1$@ %2$@", action: "Ver notas de la versión", dismiss: "Ocultar")
        case .sk: return UpstreamReleaseStrings(
            title: "Vyšiel %1$@ %2$@", action: "Zobraziť poznámky k vydaniu", dismiss: "Skryť")
        case .de: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ ist erschienen", action: "Versionshinweise ansehen", dismiss: "Ausblenden")
        case .fr: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ est disponible", action: "Voir les notes de version", dismiss: "Masquer")
        case .it: return UpstreamReleaseStrings(
            title: "È uscito %1$@ %2$@", action: "Vedi le note di rilascio", dismiss: "Nascondi")
        case .ja: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ がリリースされました", action: "リリースノートを見る", dismiss: "非表示")
        case .ko: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ 출시", action: "릴리스 노트 보기", dismiss: "숨기기")
        case .uk: return UpstreamReleaseStrings(
            title: "Вийшов %1$@ %2$@", action: "Що нового", dismiss: "Сховати")
        case .zhHans: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ 已发布", action: "查看发行说明", dismiss: "隐藏")
        case .zhTW: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ 已推出", action: "查看版本說明", dismiss: "隱藏")
        case .zhHK: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ 已推出", action: "查看版本說明", dismiss: "隱藏")
        case .nl: return UpstreamReleaseStrings(
            title: "%1$@ %2$@ is uit", action: "Bekijk release-opmerkingen", dismiss: "Verberg")
        case .cs: return UpstreamReleaseStrings(
            title: "Vyšel %1$@ %2$@", action: "Zobrazit poznámky k vydání", dismiss: "Skrýt")
        case .ca: return UpstreamReleaseStrings(
            title: "Ja ha sortit %1$@ %2$@", action: "Mostra les notes de la versió", dismiss: "Amaga")
        }
    }
}
