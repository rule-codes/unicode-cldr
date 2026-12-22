extension Unicode.CLDR.Unit {

    public struct Pattern: Sendable, Hashable {

        public let zero: String?

        public let one: String?

        public let two: String?

        public let few: String?

        public let many: String?

        public let other: String

        public init(zero: String?, one: String?, two: String?, few: String?, many: String?, other: String) {
            self.zero = zero
            self.one = one
            self.two = two
            self.few = few
            self.many = many
            self.other = other
        }
    }
}

extension Unicode.CLDR.Unit.Pattern {

    public subscript(category: Unicode.CLDR.Plural.Category) -> String {
        let form: String? =
            switch category {
            case .zero: zero
            case .one: one
            case .two: two
            case .few: few
            case .many: many
            case .other: other
            }
        return form ?? other
    }
}

extension Unicode.CLDR.Unit.Pattern {

    static let patterns: [Unicode.CLDR.Unit.Pattern] = encoded.map(Self.init(encoded:))

    init(encoded: String) {
        var forms: [Character: String] = [:]
        for form in encoded.split(separator: "|", omittingEmptySubsequences: false) {
            forms[form[form.startIndex]] = String(form.dropFirst(2))
        }
        var other = "{0}"
        if let form = forms["x"] {
            other = form
        }
        self.init(zero: forms["z"], one: forms["o"], two: forms["t"], few: forms["f"], many: forms["m"], other: other)
    }
}
