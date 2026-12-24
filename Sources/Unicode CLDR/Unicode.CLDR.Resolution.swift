import IETF_BCP_47

extension Unicode.CLDR {

    struct Resolution: Sendable {

        let first: String
    }
}

extension Unicode.CLDR.Resolution {

    init(_ tag: IETF.BCP.`47`.Tag) {
        self.init(identifier: tag.value)
    }

    init(identifier: String) {
        var rest = Substring(identifier)
        var language = Self.subtag(&rest)?.lowercased() ?? "und"
        var script: String?
        var region: String?
        var variants = ""
        while let subtag = Self.subtag(&rest) {
            if subtag.count == 1 {
                break
            }
            if script == nil, region == nil, variants.isEmpty, subtag.count == 4,
                subtag.allSatisfy({ $0.isASCII && $0.isLetter })
            {
                script = subtag.prefix(1).uppercased() + subtag.dropFirst().lowercased()
            } else if region == nil, variants.isEmpty,
                (subtag.count == 2 && subtag.allSatisfy({ $0.isASCII && $0.isLetter }))
                    || (subtag.count == 3 && subtag.allSatisfy({ $0.isASCII && $0.isNumber }))
            {
                region = subtag.uppercased()
            } else {
                variants += "-"
                variants += subtag.lowercased()
            }
        }
        language = Self.alias(language) ?? language
        let likely = region.flatMap { Self.script(language + "-" + $0) } ?? Self.script(language)
        if script == nil {
            script = likely
        }
        if script == Self.script(language) {
            script = nil
        }
        var first = language
        if let script {
            first += "-"
            first += script
        }
        if let region {
            first += "-"
            first += region
        }
        first += variants
        self.first = first
    }

    var chain: UnfoldFirstSequence<String> {
        sequence(first: first) { identifier in
            identifier == "und" ? nil : Self.parent(identifier) ?? Self.truncated(identifier)
        }
    }

    static func subtag(_ rest: inout Substring) -> Substring? {
        rest = rest.drop { $0 == "-" }
        guard !rest.isEmpty else { return nil }
        let subtag = rest.prefix { $0 != "-" }
        rest = rest[subtag.endIndex...]
        return subtag
    }

    static func truncated(_ identifier: String) -> String {
        guard let hyphen = identifier.lastIndex(of: "-") else {
            return "und"
        }
        return String(identifier[..<hyphen])
    }
}

extension Unicode.CLDR.Resolution {

    var identifier: String {
        for identifier in chain where Unicode.CLDR.Record.row(identifier) != nil {
            return identifier
        }
        return "und"
    }

    var record: Unicode.CLDR.Record {
        for identifier in chain {
            if let row = Unicode.CLDR.Record.row(identifier) {
                return Unicode.CLDR.Record(row: row)
            }
        }
        return Unicode.CLDR.Record(row: 0)
    }

    func rules(_ kind: Unicode.CLDR.Plural.Kind) -> Unicode.CLDR.Plural.Rules {
        for identifier in chain {
            let rules: Unicode.CLDR.Plural.Rules? =
                switch kind {
                case .cardinal: Unicode.CLDR.Plural.Rules.cardinal(identifier)
                case .ordinal: Unicode.CLDR.Plural.Rules.ordinal(identifier)
                }
            if let rules {
                return rules
            }
        }
        return Unicode.CLDR.Plural.Rules([])
    }

    func list(_ kind: Unicode.CLDR.List.Kind, _ width: Unicode.CLDR.List.Width) -> Unicode.CLDR.List.Pattern {
        let base: Int =
            switch kind {
            case .standard: 0
            case .or: 3
            case .unit: 6
            }
        let offset: Int =
            switch width {
            case .wide: 0
            case .short: 1
            case .narrow: 2
            }
        for identifier in chain {
            if let indices = Unicode.CLDR.List.Pattern.table(identifier) {
                return Unicode.CLDR.List.Pattern.patterns[indices[base + offset]]
            }
        }
        return Unicode.CLDR.List.Pattern(start: "{0}, {1}", middle: "{0}, {1}", end: "{0}, {1}", two: "{0}, {1}")
    }

    func unit(_ unit: Unicode.CLDR.Unit.Duration, _ width: Unicode.CLDR.Unit.Width) -> Unicode.CLDR.Unit.Pattern {
        let offset: Int =
            switch unit {
            case .century: 0
            case .decade: 1
            case .year: 2
            case .quarter: 3
            case .month: 4
            case .week: 5
            case .day: 6
            case .hour: 7
            case .minute: 8
            case .second: 9
            case .millisecond: 10
            case .microsecond: 11
            case .nanosecond: 12
            }
        let base: Int =
            switch width {
            case .long: 0
            case .short: 13
            case .narrow: 26
            }
        for identifier in chain {
            if let indices = Unicode.CLDR.Unit.Pattern.table(identifier) {
                return Unicode.CLDR.Unit.Pattern.patterns[indices[base + offset]]
            }
        }
        return Unicode.CLDR.Unit.Pattern(zero: nil, one: nil, two: nil, few: nil, many: nil, other: "{0}")
    }
}
