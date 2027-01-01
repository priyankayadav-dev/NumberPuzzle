//
//  SolvedView.swift
//  NumberPuzzle
//

import SwiftUI

/// Results card shown over the board when the puzzle is solved.
struct SolvedView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    let time: TimeInterval
    let moves: Int
    let record: GameRecord?
    let isNewRecord: Bool
    let theme: AppTheme
    let onPlayAgain: () -> Void
    let onGoHome: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.55).ignoresSafeArea()
            if !reduceMotion {
                ConfettiView(colors: theme.tileColors).ignoresSafeArea()
            }
            ViewThatFits(in: .vertical) {
                card
                ScrollView { card }
                    .scrollBounceBehavior(.basedOnSize)
            }
        }
        .accessibilityAddTraits(.isModal)
    }

    private var card: some View {
        VStack(spacing: 22) {
            VStack(spacing: 6) {
                Text("Puzzle solved!")
                    .font(.system(.title, design: .rounded, weight: .heavy))
                    .accessibilityIdentifier("solvedTitle")
                if isNewRecord {
                    Label("New personal best", systemImage: "trophy.fill")
                        .font(.system(.subheadline, design: .rounded, weight: .semibold))
                        .foregroundStyle(.yellow)
                }
            }

            HStack(spacing: 12) {
                StatView(title: "Time", value: time.clockText)
                StatView(title: "Moves", value: moves.formatted())
            }

            if let record {
                Text("Best: \(record.bestTime.clockText) and \(record.bestMoves) moves")
                    .font(.system(.footnote, design: .rounded))
                    .foregroundStyle(.white.opacity(0.75))
            }

            VStack(spacing: 8) {
                Button("Play Again", action: onPlayAgain)
                    .buttonStyle(PrimaryButtonStyle(theme: theme))
                Button("Home", action: onGoHome)
                    .font(.system(.body, design: .rounded, weight: .semibold))
                    .frame(maxWidth: .infinity, minHeight: 44)
            }
        }
        .foregroundStyle(.white)
        .padding(24)
        .frame(maxWidth: 340)
        .background(theme.backgroundColors[0], in: .rect(cornerRadius: 28))
        .padding(20)
    }
}
