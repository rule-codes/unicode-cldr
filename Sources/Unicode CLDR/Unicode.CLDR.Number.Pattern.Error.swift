extension Unicode.CLDR.Number.Pattern {

    public enum Error: Swift::Error, Equatable {
        case unterminatedQuote
        case unsupported(Character)
        case unexpected(Character)
        case missingDigits
        case misplacedDigit
        case misplacedGrouping
    }
}

extension Unicode.CLDR.Number.Pattern.Error: Swift.Hashable {}
