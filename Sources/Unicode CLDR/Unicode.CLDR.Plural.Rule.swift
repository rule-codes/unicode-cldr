import Cardinal

extension Unicode.CLDR.Plural {

    public struct Rule: Sendable, Hashable {

        public let category: Category

        public let source: String

        public let condition: [[Relation]]

        init(_ category: Category, source: String, condition: [[Relation]]) {
            self.category = category
            self.source = source
            self.condition = condition
        }
    }
}

extension Unicode.CLDR.Plural.Rule {

    public func holds(for operands: Unicode.CLDR.Plural.Operands) -> Bool {
        condition.contains { relations in
            relations.allSatisfy { $0.holds(for: operands) }
        }
    }
}

extension Unicode.CLDR.Plural.Rule {

    public init(_ category: Unicode.CLDR.Plural.Category, parsing source: some StringProtocol) throws(Error) {
        var rest = Substring(source)
        func next() -> Substring? {
            rest = rest.drop { $0 == " " || $0 == "\t" }
            guard let first = rest.first else {
                return nil
            }
            var end = rest.index(after: rest.startIndex)
            if first == "!" {
                let following = rest[end...].drop { $0 == " " || $0 == "\t" }
                if following.first == "=" {
                    rest = following.dropFirst()
                    return "!="
                }
            } else if !"=%,".contains(first) {
                while end < rest.endIndex, !" \t=%,".contains(rest[end]) {
                    rest.formIndex(after: &end)
                }
            }
            let token = rest[..<end]
            rest = rest[end...]
            return token
        }
        func peek() -> Substring? {
            let mark = rest
            defer { rest = mark }
            return next()
        }
        func integer(_ token: Substring?) throws(Error) -> Cardinal {
            guard let token, !token.isEmpty, token.count <= 18, token.allSatisfy({ $0.isASCII && $0.isNumber }),
                let value = UInt(token)
            else {
                throw .expectedNumber(String(token ?? ""))
            }
            return Cardinal(value)
        }
        var condition: [[Unicode.CLDR.Plural.Relation]] = []
        guard peek() != nil else {
            self.init(category, source: String(source), condition: [])
            return
        }
        var conjunction: [Unicode.CLDR.Plural.Relation] = []
        while true {
            guard let name = next() else {
                throw .unexpectedEnd
            }
            guard name.count == 1, let first = name.first, let operand = Unicode.CLDR.Plural.Operand(rawValue: first) else {
                throw .expectedOperand(String(name))
            }
            var modulus: Cardinal?
            var token = next()
            if token == "%" {
                modulus = try integer(next())
                token = next()
            }
            let comparison: Unicode.CLDR.Plural.Relation.Comparison
            switch token {
            case "=": comparison = .in
            case "!=": comparison = .notIn
            default: throw .expectedComparison(String(token ?? ""))
            }
            var ranges: [ClosedRange<Cardinal>] = []
            repeat {
                guard let item = next() else {
                    throw .unexpectedEnd
                }
                let bounds = item.split(separator: ".", omittingEmptySubsequences: false)
                if bounds.count == 3, bounds[1].isEmpty {
                    let lower = try integer(bounds[0])
                    let upper = try integer(bounds[2])
                    guard lower <= upper else {
                        throw .invalidRange(String(item))
                    }
                    ranges.append(lower...upper)
                } else {
                    let value = try integer(item)
                    ranges.append(value...value)
                }
            } while peek() == "," && next() != nil
            conjunction.append(Unicode.CLDR.Plural.Relation(operand, modulus: modulus, comparison, ranges))
            guard let joiner = next() else {
                break
            }
            switch joiner {
            case "and":
                continue

            case "or":
                condition.append(conjunction)
                conjunction = []

            default:
                throw .unexpected(String(joiner))
            }
        }
        condition.append(conjunction)
        self.init(category, source: String(source), condition: condition)
    }
}
