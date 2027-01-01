//
//  AppTheme.swift
//  NumberPuzzle
//

import Foundation

/// The color themes a player can choose from. Colors live in `AppTheme+Colors`.
nonisolated enum AppTheme: String, CaseIterable, Identifiable {
    case rainbow
    case candy
    case ocean
    case sunset

    var id: Self { self }

    var title: String { rawValue.capitalized }
}
