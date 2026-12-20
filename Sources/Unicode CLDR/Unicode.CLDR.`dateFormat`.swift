public import IETF_BCP_47

extension Unicode.CLDR {

    public static func dateFormat(_ style: Date.Style, in tag: IETF.BCP.`47`.Tag) -> Date.Pattern {
        Resolution(tag).record.date(style)
    }
}

extension Unicode.CLDR {

    public static func dateFormat(skeleton: Date.Skeleton, in tag: IETF.BCP.`47`.Tag) -> Date.Pattern? {
        Resolution(tag).record.skeleton(skeleton)
    }
}
