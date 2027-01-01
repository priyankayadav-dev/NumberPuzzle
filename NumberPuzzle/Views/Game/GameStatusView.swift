//
//  GameStatusView.swift
//  NumberPuzzle
//

import SwiftUI

/// Time, moves and progress for the current game.
struct GameStatusView: View {
    let viewModel: GameViewModel
    let theme: AppTheme

    var body: some View {
        VStack(spacing: 18) {
            HStack(spacing: 12) {
                StatView(title: "Time", value: viewModel.elapsedTime.clockText)
                StatView(title: "Moves", value: viewModel.moves.formatted())
                StatView(title: "Best", value: viewModel.record?.bestTime.clockText ?? "–")
            }
            progressBar
        }
    }

    private var progressBar: some View {
        VStack(alignment: .leading, spacing: 8) {
            Capsule()
                .fill(.white.opacity(0.14))
                .overlay {
                    theme.gradient
                        .mask(alignment: .leading) {
                            Capsule().scaleEffect(x: viewModel.progress, anchor: .leading)
                        }
                }
                .clipShape(.capsule)
                .frame(height: 10)

            Text("\(viewModel.board.placedTileCount) of \(viewModel.board.tileCount) tiles in place")
                .font(.system(.footnote, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(.white.opacity(0.75))
        }
        .accessibilityElement(children: .combine)
    }
}

/// A labelled value, used in the game header and the results card.
struct StatView: View {
    let title: LocalizedStringKey
    let value: String

    var body: some View {
        VStack(spacing: 2) {
            Text(title)
                .font(.system(.footnote, design: .rounded, weight: .medium))
                .foregroundStyle(.white.opacity(0.75))
            Text(value)
                .font(.system(.title2, design: .rounded, weight: .bold))
                .monospacedDigit()
                .foregroundStyle(.white)
        }
        .lineLimit(1)
        .minimumScaleFactor(0.6)
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
    }
}
