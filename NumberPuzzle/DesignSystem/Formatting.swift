//
//  Formatting.swift
//  NumberPuzzle
//

import Foundation

extension TimeInterval {
    /// Formats the interval as minutes and seconds, for example `1:05`.
    var clockText: String {
        Duration.seconds(rounded(.down)).formatted(.time(pattern: .minuteSecond))
    }
}
