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
            return String(repeating: field.letter, count: max(0, width))

        case .literal(let text):
            let doubled = text.split(separator: "'", omittingEmptySubsequences: false).joined(separator: "''")
            return text.contains { $0.isASCII && $0.isLetter } ? "'" + doubled + "'" : doubled
        }
    }

    static func filling(_ template: String, _ first: [Element], _ second: [Element]) -> Self {
        var elements: [Element] = []
        var rest = Substring(template)
        while !rest.isEmpty {
            let literal = rest.removeField(before: "{")
            if !literal.isEmpty {
                elements.append(.literal(String(literal)))
            }
            if rest.hasPrefix("0}") {
                elements += first
            } else if rest.hasPrefix("1}") {
                elements += second
            }
            rest = rest.dropFirst(2)
        }
        return Self(elements: elements)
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
