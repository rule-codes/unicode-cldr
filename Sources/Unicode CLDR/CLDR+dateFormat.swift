public import BCP_47

extension CLDR {

    public static func dateFormat(_ style: Date.Style, in tag: BCP47.Tag) -> Date.Pattern {
        Resolution(tag).record.date(style)
    }
}
