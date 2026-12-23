public import ISO_8601_1

extension Unicode.CLDR {

    public struct Days: Sendable, Hashable {

        public let names: [String]
    }
}

extension Unicode.CLDR.Days {

    public subscript(weekday: ISO.`8601`.`1`.Weekday) -> String {
        names[weekday.gregorianNumber]
    }
}
