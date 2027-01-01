//
//  ThemeSwatch.swift
//  NumberPuzzle
//

import SwiftUI

struct ThemeSwatch: View {
    let theme: AppTheme
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                RoundedRectangle(cornerRadius: 14)
                    .fill(theme.gradient)
                    .frame(height: 44)
                    .overlay {
                        RoundedRectangle(cornerRadius: 14)
                            .strokeBorder(.white.opacity(isSelected ? 0.9 : 0), lineWidth: 2)
                    }
                Text(theme.title)
                    .font(.system(.caption, design: .rounded, weight: isSelected ? .bold : .medium))
                    .foregroundStyle(.white.opacity(isSelected ? 1 : 0.75))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .frame(maxWidth: .infinity)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(theme.title) colors")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
