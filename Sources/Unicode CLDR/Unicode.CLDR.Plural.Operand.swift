extension Unicode.CLDR.Plural {

    public enum Operand: Character, Sendable, Hashable, CaseIterable {
        case n = "n"
        case i = "i"
        case v = "v"
        case w = "w"
        case f = "f"
        case t = "t"
        case c = "c"
        case e = "e"
    }
}
