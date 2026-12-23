extension Unicode.CLDR.Date {

    public enum Field: Unicode.CLDR.Field, CaseIterable {
        case era
        case year
        case month
        case standAloneMonth
        case day
        case weekday
        case standAloneWeekday
    }
}

extension Unicode.CLDR.Date.Field {

    public init?(letter: Character) {
        switch letter {
        case "G": self = .era
        case "y": self = .year
        case "M": self = .month
        case "L": self = .standAloneMonth
        case "d": self = .day
        case "E": self = .weekday
        case "c": self = .standAloneWeekday
        default: return nil
        }
    }

    public var letter: Character {
        switch self {
        case .era: "G"
        case .year: "y"
        case .month: "M"
        case .standAloneMonth: "L"
        case .day: "d"
        case .weekday: "E"
        case .standAloneWeekday: "c"
        }
    }

    public func admits(width: Int) -> Bool {
        switch self {
        case .era, .month, .standAloneMonth: (1...5).contains(width)
        case .year: width >= 1
        case .day: (1...2).contains(width)
        case .weekday: (1...6).contains(width)
        case .standAloneWeekday: (3...6).contains(width)
        }
    }
}
