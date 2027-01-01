//
//  PuzzleTileView.swift
//  NumberPuzzle
//

import SwiftUI

/// A single numbered tile. Shared by the game board and the home screen preview.
struct PuzzleTileView: View {
    let number: Int
    let tileCount: Int
    let sideLength: CGFloat
    let theme: AppTheme

    var body: some View {
        let color = theme.tileColor(for: number, of: tileCount)
        let shape = RoundedRectangle(cornerRadius: sideLength * 0.2, style: .continuous)

        Text(number, format: .number)
            .font(.system(size: sideLength * 0.42, weight: .heavy, design: .rounded))
            .foregroundStyle(.white)
            .shadow(color: .black.opacity(0.25), radius: 1, y: 1)
            .frame(width: sideLength, height: sideLength)
            .background {
                shape.fill(
                    color
                        .shadow(.inner(color: .white.opacity(0.4), radius: 1, y: 2))
                        .shadow(.drop(color: .black.opacity(0.35), radius: 3, y: 3))
                )
            }
            .contentShape(shape)
    }
}
