//
//  GameView.swift
//  NumberPuzzle
//

import SwiftUI

struct GameView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase

    @State private var viewModel: GameViewModel
    private let theme: AppTheme

    init(viewModel: GameViewModel, theme: AppTheme) {
        _viewModel = State(initialValue: viewModel)
        self.theme = theme
    }

    var body: some View {
        screen
            .task(id: viewModel.phase) { await runClock() }
            .onChange(of: scenePhase) { _, newPhase in
                if newPhase != .active { viewModel.pause() }
            }
            .sensoryFeedback(trigger: viewModel.moves) { (old: Int, new: Int) -> SensoryFeedback? in
                new > old ? .impact(weight: .light) : nil
            }
            .sensoryFeedback(trigger: viewModel.phase) { (_, new: GameViewModel.Phase) -> SensoryFeedback? in
                new == .solved ? .success : nil
            }
    }

    // MARK: - Subviews

    private var screen: some View {
        content
            .background { ThemedBackground(theme: theme) }
            .overlay { solvedOverlay }
            .navigationTitle(viewModel.difficulty.gridLabel)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { toolbarContent }
    }

    /// Stacks the status above the board, or beside it when the screen is wide.
    private var content: some View {
        GeometryReader { proxy in
            let isWide = proxy.size.width > proxy.size.height
            let layout = isWide
                ? AnyLayout(HStackLayout(spacing: 32))
                : AnyLayout(VStackLayout(spacing: 28))

            layout {
                GameStatusView(viewModel: viewModel, theme: theme)
                    .frame(maxWidth: isWide ? 260 : 560)
                boardArea
            }
            .padding(20)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    private var boardArea: some View {
        BoardView(
            board: viewModel.board,
            theme: theme,
            onTap: { index in animateMove { viewModel.tapTile(at: index) } },
            onSwipe: { direction in animateMove { viewModel.swipe(direction) } }
        )
        .blur(radius: viewModel.phase == .paused ? 18 : 0)
        .allowsHitTesting(viewModel.phase != .paused)
        .accessibilityHidden(viewModel.phase == .paused)
        .overlay {
            if viewModel.phase == .paused {
                pausedOverlay
            }
        }
        .frame(maxWidth: 560, maxHeight: 560)
    }

    private var pausedOverlay: some View {
        VStack(spacing: 16) {
            Text("Paused")
                .font(.system(.title, design: .rounded, weight: .heavy))
            Button("Resume", systemImage: "play.fill") {
                withAnimation { viewModel.resume() }
            }
            .buttonStyle(PrimaryButtonStyle(theme: theme))
            .frame(maxWidth: 200)
        }
    }

    @ViewBuilder
    private var solvedOverlay: some View {
        if viewModel.phase == .solved {
            SolvedView(
                time: viewModel.elapsedTime,
                moves: viewModel.moves,
                record: viewModel.record,
                isNewRecord: viewModel.isNewRecord,
                theme: theme,
                onPlayAgain: { withAnimation(.snappy) { viewModel.startNewGame() } },
                onGoHome: { dismiss() }
            )
            .transition(.opacity.animation(.easeOut(duration: 0.3).delay(0.25)))
        }
    }

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItemGroup(placement: .topBarTrailing) {
            Button("Pause", systemImage: "pause.fill") {
                withAnimation { viewModel.pause() }
            }
            .disabled(!viewModel.canPause)

            Button("New Game", systemImage: "shuffle") {
                withAnimation(.snappy) { viewModel.startNewGame() }
            }
            .disabled(viewModel.phase == .solved)
        }
    }

    private func animateMove(_ move: () -> Void) {
        withAnimation(.snappy(duration: 0.2), move)
    }

    // MARK: - Clock

    /// Keeps the displayed time fresh. SwiftUI cancels this whenever the phase changes.
    private func runClock() async {
        while viewModel.phase == .playing, !Task.isCancelled {
            viewModel.tick()
            try? await Task.sleep(for: .milliseconds(250))
        }
    }
}

#Preview {
    NavigationStack {
        GameView(
            viewModel: AppDependencies.live.makeGameViewModel(difficulty: .medium),
            theme: .rainbow
        )
    }
    .preferredColorScheme(.dark)
}
