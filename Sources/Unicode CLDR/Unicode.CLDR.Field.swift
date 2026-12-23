extension Unicode.CLDR {

    public protocol Field: Sendable, Hashable {

        init?(letter: Character)

        var letter: Character { get }

        func admits(width: Int) -> Bool
    }
}
