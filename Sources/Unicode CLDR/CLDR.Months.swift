extension CLDR {

    public struct Months: Sendable, Hashable {

        public let names: [String]
    }
}

extension CLDR.Months {

    public subscript(month: CLDR.Month) -> String {
        names[month.offset]
    }
}
