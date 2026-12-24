extension Unicode.CLDR {

    public struct Pattern<Field: Unicode.CLDR.Field>: Sendable, Hashable {

        public let text: String

        public let elements: [Element]
    }
}

extension Unicode.CLDR.Pattern {

    public init(_ text: some StringProtocol) throws(Error) {
        var elements: [Element] = []
        var literal = ""
        var rest = Substring(text)
        func flush() {
            if !literal.isEmpty {
                elements.append(.literal(literal))
                literal = ""
            }
        }
        while let character = rest.first {
            rest.removeFirst()
            if character == "'" {
                if rest.first == "'" {
                    literal.append("'")
                    rest.removeFirst()
                    continue
                }
                var closed = false
                while let quoted = rest.first {
                    rest.removeFirst()
                    if quoted == "'" {
                        if rest.first == "'" {
                            literal.append("'")
                            rest.removeFirst()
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
            } else if character.isASCII, character.isLetter {
                var width = 1
                while rest.first == character {
                    rest.removeFirst()
                    width += 1
                }
                guard let field = Field(letter: character) else {
                    throw .unsupportedField(character, width)
                }
                guard field.admits(width: width) else {
                    throw .unsupportedField(character, width)
                }
                flush()
                elements.append(.field(field, width))
            } else {
                literal.append(character)
            }
        }
        flush()
        self.init(text: String(text), elements: elements)
    }
}
