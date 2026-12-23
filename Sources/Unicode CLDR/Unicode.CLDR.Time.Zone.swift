extension Unicode.CLDR.Time {

    public enum Zone: Sendable, Hashable, CaseIterable {
        case specific
        case generic
        case localized
        case basic
        case iso
        case isoWithZulu
    }
}
