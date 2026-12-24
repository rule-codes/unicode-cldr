extension Unicode.CLDR.Plural {

    public struct Rules: Sendable, Hashable {

        public let rules: [Rule]

        public init(_ rules: [Rule]) {
            self.rules = rules
        }
    }
}

extension Unicode.CLDR.Plural.Rules {

    public func category(for operands: Unicode.CLDR.Plural.Operands) -> Unicode.CLDR.Plural.Category {
        rules.first { $0.holds(for: operands) }?.category ?? .other
    }

    public var categories: [Unicode.CLDR.Plural.Category] {
        rules.map { $0.category } + [.other]
    }
}
