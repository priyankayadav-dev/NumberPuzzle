//
//  HomeView.swift
//  NumberPuzzle
//

import SwiftUI

struct HomeView: View {
    private let dependencies: AppDependencies
    @State private var viewModel: HomeViewModel

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
        _viewModel = State(initialValue: dependencies.makeHomeViewModel())
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 32) {
                    header
                    difficultySection
                    themeSection
                }
                .padding(24)
                .frame(maxWidth: 520)
                .frame(maxWidth: .infinity)
            }
            .scrollBounceBehavior(.basedOnSize)
            .safeAreaInset(edge: .bottom) { playButton }
            .background { ThemedBackground(theme: viewModel.theme) }
            .toolbarVisibility(.hidden, for: .navigationBar)
            .navigationDestination(for: Difficulty.self) { difficulty in
                GameView(
                    viewModel: dependencies.makeGameViewModel(difficulty: difficulty),
                    theme: viewModel.theme
                )
            }
            .onAppear(perform: viewModel.refreshRecords)
        }
        .tint(.white)
        .preferredColorScheme(.dark)
        .sensoryFeedback(.selection, trigger: viewModel.selectedDifficulty)
        .sensoryFeedback(.selection, trigger: viewModel.theme)
    }

    private var header: some View {
        VStack(spacing: 20) {
            BoardPreview(size: viewModel.selectedDifficulty.gridSize, theme: viewModel.theme)

            VStack(spacing: 6) {
                Text("Number Puzzle")
                    .font(.system(.largeTitle, design: .rounded, weight: .heavy))
                    .accessibilityAddTraits(.isHeader)
                Text("Slide the tiles back into order")
                    .font(.system(.body, design: .rounded))
                    .foregroundStyle(.white.opacity(0.75))
            }
            .multilineTextAlignment(.center)
        }
    }

    private var difficultySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionTitle("Board")
            HStack(spacing: 12) {
                ForEach(Difficulty.allCases) { difficulty in
                    DifficultyCard(
                        difficulty: difficulty,
                        record: viewModel.records[difficulty],
                        isSelected: difficulty == viewModel.selectedDifficulty
                    ) {
                        withAnimation(.snappy) { viewModel.selectedDifficulty = difficulty }
                    }
                }
            }
        }
    }

    private var themeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionTitle("Colors")
            HStack(spacing: 12) {
                ForEach(AppTheme.allCases) { theme in
                    ThemeSwatch(theme: theme, isSelected: theme == viewModel.theme) {
                        withAnimation(.smooth) { viewModel.theme = theme }
                    }
                }
            }
        }
    }

    private var playButton: some View {
        NavigationLink(value: viewModel.selectedDifficulty) {
            Label("Play", systemImage: "play.fill")
        }
        .buttonStyle(PrimaryButtonStyle(theme: viewModel.theme))
        .accessibilityIdentifier("playButton")
        .frame(maxWidth: 472)
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
    }
}

private struct SectionTitle: View {
    private let title: LocalizedStringKey

    init(_ title: LocalizedStringKey) {
        self.title = title
    }

    var body: some View {
        Text(title)
            .font(.system(.headline, design: .rounded))
            .accessibilityAddTraits(.isHeader)
    }
}

#Preview {
    HomeView(dependencies: .live)
}
