# Number Puzzle

A colorful sliding-tile puzzle game for iOS, built with SwiftUI and MVVM. Move the tiles, put the numbers back in order, and beat your best time.

## Features

- Three board sizes: Easy (3 × 3), Medium (4 × 4) and Hard (5 × 5)
- Four color themes: Rainbow, Candy, Ocean and Sunset
- Tap or swipe to move, including several tiles at once
- Every shuffled board can be solved
- Timer, move counter, progress bar and pause
- Best time and fewest moves saved for each board
- Portrait and landscape layouts

## Requirements

- Xcode 26.3 or later
- iOS 26.2 or later

## Getting started

1. Open `NumberPuzzle.xcodeproj` in Xcode.
2. Choose an iPhone simulator and press Run.

To run on a real iPhone, first select your own team under **Signing & Capabilities**.

## Project structure

| Folder | Contents |
| --- | --- |
| `App` | App entry point and shared dependencies |
| `Models` | Puzzle rules, difficulty and records, with no UI code |
| `Services` | Storage for records and the chosen theme |
| `ViewModels` | Logic for the home and game screens |
| `Views` | Home screen, game screen and shared components |
| `DesignSystem` | Theme colors and formatting |

## Tests

Press `Cmd + U` in Xcode to run the unit and UI tests.

Debug builds accept the launch argument `-uiTesting`, which starts every board one move from solved and keeps saved records untouched.
