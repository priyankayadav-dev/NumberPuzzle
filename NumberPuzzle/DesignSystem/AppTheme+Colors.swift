//
//  AppTheme+Colors.swift
//  NumberPuzzle
//

import SwiftUI

extension AppTheme {
    /// Colors the tiles run through, from the first tile to the last.
    var tileColors: [Color] {
        switch self {
        case .rainbow:
            [Color(hex: 0xF43F5E), Color(hex: 0xF97316), Color(hex: 0x16A34A), Color(hex: 0x0891B2), Color(hex: 0x7C3AED)]
        case .candy:
            [Color(hex: 0xFB4D8D), Color(hex: 0xD946EF), Color(hex: 0x8B5CF6), Color(hex: 0x4F7DF3)]
        case .ocean:
            [Color(hex: 0x10A37F), Color(hex: 0x0891B2), Color(hex: 0x2563EB), Color(hex: 0x4F46E5)]
        case .sunset:
            [Color(hex: 0xE8890C), Color(hex: 0xF4511E), Color(hex: 0xE11D62), Color(hex: 0x9333EA)]
        }
    }

    /// Deep colors behind every screen, from top to bottom.
    var backgroundColors: [Color] {
        switch self {
        case .rainbow: [Color(hex: 0x312E81), Color(hex: 0x1E1B4B), Color(hex: 0x120F2D)]
        case .candy: [Color(hex: 0x6B1D5C), Color(hex: 0x3B1550), Color(hex: 0x1C0D33)]
        case .ocean: [Color(hex: 0x0C4A6E), Color(hex: 0x0B2F52), Color(hex: 0x071A33)]
        case .sunset: [Color(hex: 0x7A2E3A), Color(hex: 0x47193F), Color(hex: 0x1F0D2B)]
        }
    }

    var gradient: LinearGradient {
        LinearGradient(colors: tileColors, startPoint: .leading, endPoint: .trailing)
    }

    /// Color for a tile, chosen by its number so that a solved board forms a smooth gradient.
    func tileColor(for number: Int, of tileCount: Int) -> Color {
        guard tileCount > 1 else { return tileColors[0] }
        let position = Double(number - 1) / Double(tileCount - 1) * Double(tileColors.count - 1)
        let lower = min(max(Int(position), 0), tileColors.count - 2)
        return tileColors[lower].mix(with: tileColors[lower + 1], by: position - Double(lower))
    }
}

extension Color {
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
