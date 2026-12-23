extension Unicode.CLDR.Time {

    public enum Clock: Sendable, Hashable, CaseIterable {
        case twelve
        case twentyFour
    }
}

extension Unicode.CLDR.Time.Clock {

    var letter: String {
        switch self {
        case .twelve: "h"
        case .twentyFour: "H"
        }
    }
}
