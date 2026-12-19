public import IETF_BCP_47

extension Unicode.CLDR {

    public static func listPattern(_ kind: List.Kind = .standard, _ width: List.Width = .wide, in tag: IETF.BCP.`47`.Tag) -> List.Pattern {
        Resolution(tag).list(kind, width)
    }

    public static func list(_ items: some Swift.Collection<String>, _ kind: List.Kind = .standard, _ width: List.Width = .wide, in tag: IETF.BCP.`47`.Tag) -> String {
        listPattern(kind, width, in: tag).format(items)
    }
}
