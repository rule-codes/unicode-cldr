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
        var language = rest.removeField(before: "-").lowercased()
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

    func nearest<Value>(_ find: (String) -> Value?) -> Value? {
        var identifier = first
        while true {
            if let value = find(identifier) {
                return value
            }
            if identifier == "und" {
                return nil
            }
            identifier = Self.parent(identifier) ?? Self.truncated(identifier)
        }
    }

    static func subtag(_ rest: inout Substring) -> Substring? {
        rest = rest.drop { $0 == "-" }
        return rest.isEmpty ? nil : rest.removeField(before: "-")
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
        nearest { Unicode.CLDR.Record.entry($0) == nil ? nil : $0 } ?? "und"
    }

    var record: Unicode.CLDR.Record {
        nearest(Unicode.CLDR.Record.entry) ?? .root
    }

    func rules(_ kind: Unicode.CLDR.Plural.Kind) -> Unicode.CLDR.Plural.Rules {
        let rules =
            switch kind {
            case .cardinal: nearest(Unicode.CLDR.Plural.Rules.cardinal)
            case .ordinal: nearest(Unicode.CLDR.Plural.Rules.ordinal)
            }
        return rules ?? Unicode.CLDR.Plural.Rules([])
    }

    func list(_ kind: Unicode.CLDR.List.Kind, _ width: Unicode.CLDR.List.Width) -> Unicode.CLDR.List.Pattern {
        let kinds = nearest(Unicode.CLDR.List.Pattern.table) ?? Unicode.CLDR.List.Pattern.root
        let widths =
            switch kind {
            case .standard: kinds[0]
            case .or: kinds[1]
            case .unit: kinds[2]
            }
        let number =
            switch width {
            case .wide: widths[0]
            case .short: widths[1]
            case .narrow: widths[2]
            }
        return Unicode.CLDR.Record.row(number, of: Unicode.CLDR.List.Pattern.patterns)
    }

    func unit(_ unit: Unicode.CLDR.Unit.Duration, _ width: Unicode.CLDR.Unit.Width) -> Unicode.CLDR.Unit.Pattern {
        let widths = nearest(Unicode.CLDR.Unit.Pattern.table) ?? Unicode.CLDR.Unit.Pattern.root
        let units =
            switch width {
            case .long: widths[0]
            case .short: widths[1]
            case .narrow: widths[2]
            }
        let number =
            switch unit {
            case .century: units[0]
            case .decade: units[1]
            case .year: units[2]
            case .quarter: units[3]
            case .month: units[4]
            case .week: units[5]
            case .day: units[6]
            case .hour: units[7]
            case .minute: units[8]
            case .second: units[9]
            case .millisecond: units[10]
            case .microsecond: units[11]
            case .nanosecond: units[12]
            }
        return Unicode.CLDR.Record.row(number, of: Unicode.CLDR.Unit.Pattern.patterns)
    }
}
