extension Unicode.CLDR {

    public struct Months: Sendable, Hashable {

        public let names: [String]
    }
}

extension Unicode.CLDR.Months {

    public subscript(month: Unicode.CLDR.Month) -> String {
        names[month.offset]
    }
}
