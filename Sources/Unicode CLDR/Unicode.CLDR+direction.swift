public import BCP_47

extension Unicode.CLDR {

    public static func direction(in tag: BCP47.Tag) -> Direction {
        Resolution(tag).record.direction
    }
}
