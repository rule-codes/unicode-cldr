extension Unicode.CLDR.List.Pattern {

    public func format(_ items: some Swift.Collection<String>) -> String {
        var remaining = items.reversed().makeIterator()
        guard let last = remaining.next() else {
            return ""
        }
        guard let previous = remaining.next() else {
            return last
        }
        guard var current = remaining.next() else {
            return Self.substitute(two, previous, last)
        }
        var result = Self.substitute(end, previous, last)
        while let next = remaining.next() {
            result = Self.substitute(middle, current, result)
            current = next
        }
        return Self.substitute(start, current, result)
    }

    static func substitute(_ template: String, _ first: String, _ second: String) -> String {
        var result = ""
        var rest = Substring(template)
        while let open = rest.firstIndex(of: "{") {
            result += rest[..<open]
            let placeholder = rest[open...].prefix(3)
            switch placeholder {
            case "{0}":
                result += first
                rest = rest[open...].dropFirst(3)

            case "{1}":
                result += second
                rest = rest[open...].dropFirst(3)

            default:
                result += "{"
                rest = rest[open...].dropFirst()
            }
        }
        result += rest
        return result
    }
}
