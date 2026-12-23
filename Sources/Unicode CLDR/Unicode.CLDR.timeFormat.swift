public import IETF_BCP_47

extension Unicode.CLDR {

    public static func cycle(in tag: IETF.BCP.`47`.Tag) -> Time.Cycle {
        Resolution(tag).cycle
    }

    public static func timeFormat(_ style: Time.Style, clock: Time.Clock? = nil, in tag: IETF.BCP.`47`.Tag) -> Time.Pattern {
        Resolution(tag).time(style, clock)
    }

    public static func timeFormat(skeleton: Time.Skeleton, in tag: IETF.BCP.`47`.Tag) -> Time.Pattern? {
        Resolution(tag).time(skeleton)
    }
}
