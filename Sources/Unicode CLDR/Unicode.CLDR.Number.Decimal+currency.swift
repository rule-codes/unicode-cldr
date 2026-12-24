public import IETF_BCP_47
public import ISO_4217

extension Unicode.CLDR.Number.Decimal {

    public func formatted(
        currency: ISO.`4217`.Code,
        _ format: Unicode.CLDR.Number.Format = .currency,
        in tag: IETF.BCP.`47`.Tag
    ) -> String {
        var text = ""
        for part in formattedParts(currency: currency, format, in: tag) {
            text += part.text
        }
        return text
    }

    public func formattedParts(
        currency: ISO.`4217`.Code,
        _ format: Unicode.CLDR.Number.Format = .currency,
        in tag: IETF.BCP.`47`.Tag
    ) -> [Unicode.CLDR.Number.Part] {
        let record = Unicode.CLDR.Resolution(tag).record
        let pattern = record.currencyPattern
        let number = record.number
        let localized = Unicode.CLDR.Number.Data(
            digits: number.digits,
            symbols: number.symbols,
            pattern: pattern,
            minimumGroupingDigits: number.minimumGroupingDigits
        )
        let symbol = record.currencySymbol(currency.value) ?? currency.value
        return format.parts(format.rounded(self, pattern), localized, symbol: symbol)
    }
}

extension Unicode.CLDR.Number.Format {

    public static let currency = Self()
}
