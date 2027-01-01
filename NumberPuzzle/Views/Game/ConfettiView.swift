//
//  ConfettiView.swift
//  NumberPuzzle
//

import SwiftUI

/// A single burst of falling confetti.
struct ConfettiView: View {
    let colors: [Color]

    @State private var startDate = Date.now
    @State private var isFinished = false
    @State private var pieces = (0..<90).map { _ in Piece() }

    private static let duration: TimeInterval = 5

    var body: some View {
        TimelineView(.animation(paused: isFinished)) { timeline in
            Canvas { context, size in
                let elapsed = timeline.date.timeIntervalSince(startDate)
                for piece in pieces {
                    draw(piece, elapsed: elapsed, in: &context, size: size)
                }
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
        .task {
            try? await Task.sleep(for: .seconds(Self.duration))
            isFinished = true
        }
    }

    private func draw(_ piece: Piece, elapsed: TimeInterval, in context: inout GraphicsContext, size: CGSize) {
        let time = elapsed - piece.delay
        guard time > 0 else { return }

        let y = -20 + time * piece.speed * size.height
        guard y < size.height + 20 else { return }
        let x = piece.x * size.width + sin(time * piece.swayRate) * 18

        var pieceContext = context
        pieceContext.translateBy(x: x, y: y)
        pieceContext.rotate(by: .radians(time * piece.spin))
        pieceContext.fill(
            Path(roundedRect: CGRect(x: -5, y: -3.5, width: 10, height: 7), cornerRadius: 2),
            with: .color(colors[piece.colorSeed % colors.count])
        )
    }

    private struct Piece {
        let x = Double.random(in: 0...1)
        let delay = Double.random(in: 0...1.2)
        /// Screen heights travelled per second.
        let speed = Double.random(in: 0.3...0.6)
        let swayRate = Double.random(in: 1.5...4)
        let spin = Double.random(in: -5...5)
        let colorSeed = Int.random(in: 0..<1_000)
    }
}
