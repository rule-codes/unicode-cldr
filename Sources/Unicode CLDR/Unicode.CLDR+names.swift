public import IETF_BCP_47

extension Unicode.CLDR {

    public static func months(_ width: Months.Width, in tag: IETF.BCP.`47`.Tag, context: Context = .format) -> Months {
        Resolution(tag).record.months(width, context)
    }

    public static func days(_ width: Days.Width, in tag: IETF.BCP.`47`.Tag, context: Context = .format) -> Days {
        Resolution(tag).record.days(width, context)
    }
}
