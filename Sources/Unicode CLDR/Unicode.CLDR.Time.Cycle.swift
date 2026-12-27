extension Unicode.CLDR.Time {

    public enum Cycle: Sendable, Hashable, CaseIterable {
        case h11
        case h12
        case h23
        case h24
    }
}

extension Unicode.CLDR.Time.Cycle {

    public var clock: Unicode.CLDR.Time.Clock {
        switch self {
        case .h11, .h12: .twelve
        case .h23, .h24: .twentyFour
        }
    }

    func hour(_ hour: Int) -> Int {
        switch self {
        case .h11: hour % 12
        case .h12: hour % 12 == 0 ? 12 : hour % 12
        case .h23: hour % 24
        case .h24: hour % 24 == 0 ? 24 : hour % 24
        }
    }
}
