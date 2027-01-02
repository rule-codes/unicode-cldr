public import Unicode_CLDR

extension Unicode.CLDR {

    public enum Laws {}
}

extension Unicode.CLDR.Laws {

    @inlinable
    public static func spelling<F: Unicode.CLDR.Field>(_ field: F) -> Bool {
        F(letter: field.letter) == field
    }

    @inlinable
    public static func reading<F: Unicode.CLDR.Field>(_ letter: Character, as _: F.Type) -> Bool {
        F(letter: letter).map { $0.letter == letter } ?? true
    }
}
