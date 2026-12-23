extension Unicode.CLDR.Date {

    public enum Style: Sendable, Hashable, CaseIterable {
        case full
        case long
        case medium
        case short
    }
}

extension Unicode.CLDR.Date.Style {

    var row: Int {
        switch self {
        case .full: 0
        case .long: 1
        case .medium: 2
        case .short: 3
        }
    }
}
