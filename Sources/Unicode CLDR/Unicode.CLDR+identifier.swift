public import IETF_BCP_47

extension Unicode.CLDR {

    public static var identifiers: [String] {
        Record.identifiers
    }

    public static func identifier(in tag: IETF.BCP.`47`.Tag) -> String {
        Resolution(tag).identifier
    }
}
