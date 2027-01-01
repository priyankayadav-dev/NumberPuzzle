//
//  DifficultyCard.swift
//  NumberPuzzle
//

import SwiftUI

struct DifficultyCard: View {
    let difficulty: Difficulty
    let record: GameRecord?
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(difficulty.gridLabel)
                    .font(.system(.title3, design: .rounded, weight: .heavy))
                Text(difficulty.title)
                    .font(.system(.subheadline, design: .rounded, weight: .medium))
                Text(record.map { "Best \($0.bestTime.clockText)" } ?? "Not solved")
                    .font(.system(.caption, design: .rounded))
                    .monospacedDigit()
                    .opacity(0.75)
                    .padding(.top, 4)
            }
            .lineLimit(1)
            .minimumScaleFactor(0.7)
            .foregroundStyle(.white)
            .padding(.vertical, 14)
            .padding(.horizontal, 6)
            .frame(maxWidth: .infinity)
            .background(.white.opacity(isSelected ? 0.22 : 0.08), in: .rect(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .strokeBorder(.white.opacity(isSelected ? 0.9 : 0), lineWidth: 2)
            }
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        .accessibilityIdentifier("difficulty-\(difficulty.rawValue)")
    }
}
