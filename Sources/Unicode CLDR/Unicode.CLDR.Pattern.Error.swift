extension Unicode.CLDR.Pattern {

    public enum Error: Swift::Error, Equatable {
        case unterminatedQuote
        case unsupportedField(Character, Int)
    }
}

extension Unicode.CLDR.Pattern.Error: Swift.Hashable {}
