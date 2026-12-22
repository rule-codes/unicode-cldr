extension Unicode.CLDR.Date.Pattern {

    public enum Error: Swift::Error, Sendable, Equatable {
        case unterminatedQuote
        case unsupportedField(Character, Int)
    }
}

extension Unicode.CLDR.Date.Pattern.Error: Swift.Hashable {}
