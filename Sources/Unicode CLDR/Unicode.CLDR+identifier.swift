public import BCP_47

extension Unicode.CLDR {

    public static var identifiers: [String] {
        Record.identifiers
    }

    public static func identifier(in tag: BCP47.Tag) -> String {
        Resolution(tag).identifier
    }
}
