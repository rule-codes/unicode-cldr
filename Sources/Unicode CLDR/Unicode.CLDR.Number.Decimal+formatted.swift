public import IETF_BCP_47

extension Unicode.CLDR.Number.Decimal {

    public func rounded(_ format: Unicode.CLDR.Number.Format, in tag: IETF.BCP.`47`.Tag) -> Self {
        format.rounded(self, Unicode.CLDR.Resolution(tag).record.number.pattern)
    }

    public func formatted(_ format: Unicode.CLDR.Number.Format, in tag: IETF.BCP.`47`.Tag) -> String {
        formatted(format, Unicode.CLDR.Resolution(tag).record.number)
    }

    public func formattedParts(_ format: Unicode.CLDR.Number.Format, in tag: IETF.BCP.`47`.Tag) -> [Unicode.CLDR.Number.Part] {
        formattedParts(format, Unicode.CLDR.Resolution(tag).record.number)
    }

    func formatted(_ format: Unicode.CLDR.Number.Format, _ data: Unicode.CLDR.Number.Data) -> String {
        var text = ""
        for part in formattedParts(format, data) {
            text += part.text
        }
        return text
    }

    func formattedParts(_ format: Unicode.CLDR.Number.Format, _ data: Unicode.CLDR.Number.Data) -> [Unicode.CLDR.Number.Part] {
        format.parts(format.rounded(self, data.pattern), data)
    }
}
