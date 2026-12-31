extension Unicode.CLDR.Number.Decimal {

    public enum Error: Swift::Error, Equatable {
        case missingDigits
        case leadingZero
        case exponentOutOfRange
        case unexpected(Character)
    }
}

extension Unicode.CLDR.Number.Decimal.Error: Swift.Hashable {}
