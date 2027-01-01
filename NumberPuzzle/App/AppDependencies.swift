//
//  AppDependencies.swift
//  NumberPuzzle
//

import Foundation

/// Creates the objects shared by the app's screens.
struct AppDependencies {
    let storage: GameStorage
    let makeBoard: GameViewModel.BoardFactory

    static let live = AppDependencies(
        storage: UserDefaultsGameStorage(),
        makeBoard: { PuzzleBoard.shuffled(size: $0.gridSize) }
    )

    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(storage: storage)
    }

    func makeGameViewModel(difficulty: Difficulty) -> GameViewModel {
        GameViewModel(difficulty: difficulty, storage: storage, makeBoard: makeBoard)
    }
}

#if DEBUG
extension AppDependencies {
    /// Launch argument used by UI tests to get a predictable game.
    static let uiTestingArgument = "-uiTesting"

    /// Every board is one move from solved, and nothing touches the player's real data.
    static var uiTesting: AppDependencies {
        let suiteName = "NumberPuzzle.uiTesting"
        let defaults = UserDefaults(suiteName: suiteName) ?? .standard
        defaults.removePersistentDomain(forName: suiteName)

        return AppDependencies(
            storage: UserDefaultsGameStorage(defaults: defaults),
            makeBoard: { difficulty in
                var board = PuzzleBoard(size: difficulty.gridSize)
                board.slide(.right)
                return board
            }
        )
    }
}
#endif
