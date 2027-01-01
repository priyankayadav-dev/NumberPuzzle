//
//  NumberPuzzleUITests.swift
//  NumberPuzzleUITests
//

import XCTest

final class NumberPuzzleUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    /// Plays a game that is one move from solved and checks the result reaches the home screen.
    @MainActor
    func testSolvingPuzzleShowsResultAndRecord() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-uiTesting"]
        app.launch()

        app.buttons["difficulty-easy"].tap()
        app.buttons["playButton"].tap()

        let lastTile = app.buttons["tile-8"]
        XCTAssertTrue(lastTile.waitForExistence(timeout: 5))
        lastTile.tap()

        XCTAssertTrue(app.staticTexts["solvedTitle"].waitForExistence(timeout: 5))
        app.buttons["Home"].tap()

        let easyCard = app.buttons["difficulty-easy"]
        XCTAssertTrue(easyCard.waitForExistence(timeout: 5))
        XCTAssertTrue(easyCard.label.contains("Best"))
    }
}
