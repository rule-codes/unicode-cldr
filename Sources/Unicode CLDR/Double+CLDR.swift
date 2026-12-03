public import BCP_47

extension Double {

    public func formatted(_ format: CLDR.Number.Format, in tag: BCP47.Tag) -> String {
        formatted(format, CLDR.Resolution(tag).record.number)
    }

    public func formattedParts(_ format: CLDR.Number.Format, in tag: BCP47.Tag) -> [CLDR.Number.Part] {
        formattedParts(format, CLDR.Resolution(tag).record.number)
    }

    func formatted(_ format: CLDR.Number.Format, _ data: CLDR.Number.Data) -> String {
        formattedParts(format, data).map(\.text).joined()
    }

    func formattedParts(_ format: CLDR.Number.Format, _ data: CLDR.Number.Data) -> [CLDR.Number.Part] {
        guard let decimal = CLDR.Number.Decimal(self) else {
            if isNaN {
                return [.nan(data.symbols.nan)]
            }
            return format.signed([.infinity(data.symbols.infinity)], negative: sign == .minus, zero: false, data)
        }
        return decimal.formattedParts(format, data)
    }
}
