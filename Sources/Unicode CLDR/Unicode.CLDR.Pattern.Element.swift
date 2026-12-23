extension Unicode.CLDR.Pattern {

    public enum Element: Sendable, Hashable {
        case literal(String)
        case field(Field, Int)
    }
}
