extension Unicode.CLDR.Pattern {

    init(elements: [Element]) {
        var joined: [Element] = []
        for element in elements {
            if case .literal(let text) = element, case .literal(let before)? = joined.last {
                joined.removeLast()
                joined.append(.literal(before + text))
            } else {
                joined.append(element)
            }
        }
        self.init(text: joined.map(Self.text).joined(), elements: joined)
    }

    static func text(_ element: Element) -> String {
        switch element {
        case .field(let field, let width):
            return String(repeating: field.letter, count: width)

        case .literal(let text):
            let doubled = text.split(separator: "'", omittingEmptySubsequences: false).joined(separator: "''")
            return text.contains { $0.isASCII && $0.isLetter } ? "'" + doubled + "'" : doubled
        }
    }

    static func filling(_ template: some StringProtocol, _ first: [Element], _ second: [Element]) -> Self? {
        var elements: [Element] = []
        var rest = Substring(template)
        while let open = rest.firstIndex(of: "{") {
            guard let literal: Self = Unicode.CLDR.Record.pattern(String(rest[..<open])) else {
                return nil
            }
            elements += literal.elements
            elements += rest[open...].hasPrefix("{0}") ? first : second
            rest = rest[open...].dropFirst(3)
        }
        guard let literal: Self = Unicode.CLDR.Record.pattern(String(rest)) else {
            return nil
        }
        return Self(elements: elements + literal.elements)
    }

    func map<Other>(_ transform: (Field) -> Other) -> Unicode.CLDR.Pattern<Other> {
        Unicode.CLDR.Pattern<Other>(
            text: text,
            elements: elements.map { element in
                switch element {
                case .literal(let text): .literal(text)
                case .field(let field, let width): .field(transform(field), width)
                }
            }
        )
    }
}
