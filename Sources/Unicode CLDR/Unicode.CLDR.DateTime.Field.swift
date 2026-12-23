extension Unicode.CLDR.DateTime {

    public enum Field: Unicode.CLDR.Field {
        case date(Unicode.CLDR.Date.Field)
        case time(Unicode.CLDR.Time.Field)
    }
}

extension Unicode.CLDR.DateTime.Field {

    public init?(letter: Character) {
        if let field = Unicode.CLDR.Date.Field(letter: letter) {
            self = .date(field)
        } else if let field = Unicode.CLDR.Time.Field(letter: letter) {
            self = .time(field)
        } else {
            return nil
        }
    }

    public var letter: Character {
        switch self {
        case .date(let field): field.letter
        case .time(let field): field.letter
        }
    }

    public func admits(width: Int) -> Bool {
        switch self {
        case .date(let field): field.admits(width: width)
        case .time(let field): field.admits(width: width)
        }
    }
}
