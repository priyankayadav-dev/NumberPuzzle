//
//  ThemedBackground.swift
//  NumberPuzzle
//

import SwiftUI

struct ThemedBackground: View {
    let theme: AppTheme

    var body: some View {
        LinearGradient(colors: theme.backgroundColors, startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
    }
}
