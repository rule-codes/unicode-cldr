public import Cardinal

extension Unicode.CLDR.Number {

    public struct Pattern: Sendable, Hashable {

        public let text: String

        public let positive: Affixes

        public let negative: Affixes?

        public let minimumIntegerDigits: Cardinal

        public let minimumFractionDigits: Cardinal

        public let maximumFractionDigits: Cardinal

        public let grouping: Grouping?
    }
}

extension Unicode.CLDR.Number.Pattern {

    public init(_ text: some StringProtocol) throws(Error) {
        var rest = Substring(text)
        let positive = try Self.subpattern(&rest)
        var negative: Affixes?
        if !rest.isEmpty {
            rest = rest.dropFirst()
            negative = try Self.subpattern(&rest).affixes
            if let character = rest.first {
                throw .unexpected(character)
            }
        }
        let number = positive.number
        self.init(
            text: String(text),
            positive: positive.affixes,
            negative: negative,
            minimumIntegerDigits: number.minimumIntegerDigits,
            minimumFractionDigits: number.minimumFractionDigits,
            maximumFractionDigits: number.maximumFractionDigits,
            grouping: number.grouping
        )
    }

    typealias Body = (
        minimumIntegerDigits: Cardinal,
        minimumFractionDigits: Cardinal,
        maximumFractionDigits: Cardinal,
        grouping: Grouping?
    )

    static func subpattern(_ rest: inout Substring) throws(Error) -> (affixes: Affixes, number: Body) {
        let beforePrefix = rest
        try affix(&rest) { _ in }
        let number = try body(&rest)
        let beforeSuffix = rest
        try affix(&rest) { _ in }
        if let character = rest.first, character != ";" {
            throw .unexpected(character)
        }
        return (Affixes(prefix: try pieces(beforePrefix), suffix: try pieces(beforeSuffix)), number)
    }

    static func pieces(_ text: Substring) throws(Error) -> [Affix] {
        var counted = text
        var count = 0
        try affix(&counted) { _ in count &+= 1 }
        var rest = text
        var pieces: [Affix] = []
        pieces.reserveCapacity(count)
        try affix(&rest) { pieces.append($0) }
        return pieces
    }

    static func affix(_ rest: inout Substring, _ emit: (Affix) -> Void) throws(Error) {
        var literal = ""
        func flush() {
            if !literal.isEmpty {
                emit(.text(literal))
                literal = ""
            }
        }
        while let character = rest.first {
            switch character {
            case "#", "0", ",", ".", ";":
                flush()
                return

            case "'":
                rest = rest.dropFirst()
                if rest.first == "'" {
                    literal.append("'")
                    rest = rest.dropFirst()
                    continue
                }
                var closed = false
                while let quoted = rest.first {
                    rest = rest.dropFirst()
                    if quoted == "'" {
                        if rest.first == "'" {
                            literal.append("'")
                            rest = rest.dropFirst()
                            continue
                        }
                        closed = true
                        break
                    }
                    literal.append(quoted)
                }
                guard closed else {
                    throw .unterminatedQuote
                }

            case "-":
                flush()
                emit(.minusSign)
                rest = rest.dropFirst()

            case "+":
                flush()
                emit(.plusSign)
                rest = rest.dropFirst()

            case "¤":
                flush()
                rest = rest.dropFirst()
                guard rest.first != "¤" else {
                    throw .unsupported(character)
                }
                emit(.currency)

            case "%", "‰", "*", "@", "E", "1", "2", "3", "4", "5", "6", "7", "8", "9":
                throw .unsupported(character)

            default:
                literal.append(character)
                rest = rest.dropFirst()
            }
        }
        flush()
    }

    static func body(_ rest: inout Substring) throws(Error) -> Body {
        var digits = 0
        var zeros = 0
        var misplaced = false
        var separators = 0
        var group = 0
        var previous = 0
        while let character = rest.first, character == "#" || character == "0" || character == "," {
            rest = rest.dropFirst()
            if character == "," {
                separators += 1
                previous = group
                group = 0
                continue
            }
            digits += 1
            group &+= 1
            if character == "0" {
                zeros += 1
            } else if zeros > 0 {
                misplaced = true
            }
        }
        var fraction = 0
        var fractionZeros = 0
        var optional = false
        if rest.first == "." {
            rest = rest.dropFirst()
            while let character = rest.first, character == "#" || character == "0" {
                rest = rest.dropFirst()
                fraction += 1
                if character == "#" {
                    optional = true
                    continue
                }
                fractionZeros += 1
                if optional {
                    misplaced = true
                }
            }
        }
        guard digits > 0 || fraction > 0 else {
            throw .missingDigits
        }
        guard !misplaced else {
            throw .misplacedDigit
        }
        var grouping: Grouping?
        if separators > 0 {
            guard group > 0 else {
                throw .misplacedGrouping
            }
            let secondary = separators > 1 ? previous : group
            guard secondary > 0 else {
                throw .misplacedGrouping
            }
            grouping = Grouping(primary: Cardinal(UInt(group)), secondary: Cardinal(UInt(secondary)))
        }
        return (
            minimumIntegerDigits: Cardinal(UInt(zeros)),
            minimumFractionDigits: Cardinal(UInt(fractionZeros)),
            maximumFractionDigits: Cardinal(UInt(fraction)),
            grouping: grouping
        )
    }
}
