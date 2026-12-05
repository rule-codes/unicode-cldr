public import IETF_BCP_47

extension Unicode.CLDR {

    public static func direction(in tag: IETF.BCP.`47`.Tag) -> Direction {
        Resolution(tag).record.direction
    }
}
