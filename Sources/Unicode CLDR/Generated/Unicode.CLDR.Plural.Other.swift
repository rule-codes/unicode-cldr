extension Unicode.CLDR.Plural {

    public enum Other: Unicode.CLDR.Plural.`Protocol` {
        case other
    }
}

extension Unicode.CLDR.Plural.Other {

    public init?(_ category: Unicode.CLDR.Plural.Category) {
        switch category {
        case .other: self = .other
        default: return nil
        }
    }

    public var category: Unicode.CLDR.Plural.Category {
        switch self {
        case .other: .other
        }
    }
}
