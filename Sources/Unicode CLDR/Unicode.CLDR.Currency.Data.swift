extension Unicode.CLDR.Currency {

    struct Data: Sendable {

        let pattern: Unicode.CLDR.Number.Pattern

        let symbols: [String: String]
    }
}
