//
//  NumberPuzzleApp.swift
//  NumberPuzzle
//

import SwiftUI

@main
struct NumberPuzzleApp: App {
    private let dependencies: AppDependencies

    init() {
        #if DEBUG
        let isUITesting = ProcessInfo.processInfo.arguments.contains(AppDependencies.uiTestingArgument)
        dependencies = isUITesting ? .uiTesting : .live
        #else
        dependencies = .live
        #endif
    }

    var body: some Scene {
        WindowGroup {
            HomeView(dependencies: dependencies)
        }
    }
}
