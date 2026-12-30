extension Unicode.CLDR.Plural {

    public struct Language<Cardinal: Unicode.CLDR.Plural.`Protocol`, Ordinal: Unicode.CLDR.Plural.`Protocol`>: Sendable {

        let cardinals: Unicode.CLDR.Plural.Rules

        let ordinals: Unicode.CLDR.Plural.Rules

        init(_ identifier: String) {
            let resolution = Unicode.CLDR.Resolution(identifier: identifier)
            self.cardinals = resolution.rules(.cardinal)
            self.ordinals = resolution.rules(.ordinal)
        }
    }
}

extension Unicode.CLDR.Plural.Language {

    public func rules(_ kind: Unicode.CLDR.Plural.Kind) -> Unicode.CLDR.Plural.Rules {
        switch kind {
        case .cardinal: cardinals
        case .ordinal: ordinals
        }
    }

    public func cardinal(_ operands: Unicode.CLDR.Plural.Operands) -> Cardinal {
        cardinals.rules.first { $0.holds(for: operands) }.flatMap { Cardinal($0.category) } ?? .other
    }

    public func cardinal(_ value: some BinaryInteger) -> Cardinal {
        cardinal(Unicode.CLDR.Plural.Operands(value))
    }

    public func cardinal(_ value: Unicode.CLDR.Number.Decimal) -> Cardinal {
        cardinal(Unicode.CLDR.Plural.Operands(value))
    }

    public func ordinal(_ operands: Unicode.CLDR.Plural.Operands) -> Ordinal {
        ordinals.rules.first { $0.holds(for: operands) }.flatMap { Ordinal($0.category) } ?? .other
    }

    public func ordinal(_ value: some BinaryInteger) -> Ordinal {
        ordinal(Unicode.CLDR.Plural.Operands(value))
    }

    public func ordinal(_ value: Unicode.CLDR.Number.Decimal) -> Ordinal {
        ordinal(Unicode.CLDR.Plural.Operands(value))
    }
}

extension Unicode.CLDR.Plural.Language: Swift.Equatable where Cardinal: Swift.Equatable, Ordinal: Swift.Equatable {}
extension Unicode.CLDR.Plural.Language: Swift.Hashable where Cardinal: Swift.Hashable, Ordinal: Swift.Hashable {}
