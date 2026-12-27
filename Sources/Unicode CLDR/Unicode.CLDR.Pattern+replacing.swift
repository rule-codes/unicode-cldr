extension Unicode.CLDR.Pattern {

    func replacing(_ letter: Character, by replacement: [Element]) -> Self {
        Self(
            elements: elements.flatMap { element in
                if case .field(let field, _) = element, field.letter == letter { replacement } else { [element] }
            }
        )
    }

    func adding(fraction digits: Int, after decimal: String) -> Self? {
        let split = elements.lastIndex { element in
            if case .field(let field, _) = element { field.letter == "s" } else { false }
        }
        guard let split, let fraction = Field(letter: "S") else {
            return nil
        }
        var result: [Element] = []
        for (index, element) in elements.enumerated() {
            result.append(element)
            if index == split {
                result += [.literal(decimal), .field(fraction, digits)]
            }
        }
        return Self(elements: result)
    }
}

extension Unicode.CLDR.Pattern where Field == Unicode.CLDR.Time.Field {

    var clock: Unicode.CLDR.Time.Clock? {
        elements.lazy.compactMap { element in
            if case .field(.hour(let cycle), _) = element { cycle.clock } else { nil }
        }.first
    }
}
