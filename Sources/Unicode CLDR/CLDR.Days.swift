public import ISO_8601

extension CLDR {

    public struct Days: Sendable, Hashable {

        public let names: [String]
    }
}

extension CLDR.Days {

    public subscript(weekday: ISO.`8601`.Weekday) -> String {
        names[weekday.gregorianNumber]
    }
}
