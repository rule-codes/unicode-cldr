public import BCP_47

extension CLDR.Number.Decimal {

    public func rounded(_ format: CLDR.Number.Format, in tag: BCP47.Tag) -> Self {
        format.rounded(self, CLDR.Resolution(tag).record.number.pattern)
    }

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
        format.parts(format.rounded(self, data.pattern), data)
    }
}
