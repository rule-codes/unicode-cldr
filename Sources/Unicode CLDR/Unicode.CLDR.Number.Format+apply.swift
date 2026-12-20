import Cardinal

extension Unicode.CLDR.Number.Format {

    func rounded(_ decimal: Unicode.CLDR.Number.Decimal, _ pattern: Unicode.CLDR.Number.Pattern) -> Unicode.CLDR.Number.Decimal {
        let significant = minimumSignificantDigits != nil || maximumSignificantDigits != nil
        let minimumSignificant = max(1, Int(clamping: minimumSignificantDigits ?? 1))
        let maximumSignificant = max(minimumSignificant, Int(clamping: maximumSignificantDigits ?? 21))
        let minimumFraction = Int(clamping: minimumFractionDigits ?? pattern.minimumFractionDigits)
        let maximumFraction = max(minimumFraction, Int(clamping: maximumFractionDigits ?? pattern.maximumFractionDigits))
        let bySignificance = {
            decimal
                .rounded(significantDigits: maximumSignificant, rounding)
                .trimmed(toSignificantDigits: minimumSignificant)
                .padded(toSignificantDigits: minimumSignificant)
        }
        let byFraction = {
            decimal
                .rounded(fractionDigits: maximumFraction, increment: Int(clamping: increment), rounding)
                .trimmed(toFractionDigits: minimumFraction)
                .padded(toFractionDigits: minimumFraction)
        }
        let result: Unicode.CLDR.Number.Decimal
        switch priority {
        case .auto:
            result = significant ? bySignificance() : byFraction()

        case .morePrecision, .lessPrecision:
            let significantPosition = maximumSignificant - decimal.point
            let more = significantPosition >= maximumFraction
            result = (priority == .morePrecision) == more ? bySignificance() : byFraction()
        }
        guard trailingZeros == .stripIfInteger, result.fractionDigits.allSatisfy({ $0 == 0 }) else {
            return result
        }
        return result.trimmed(toFractionDigits: 0)
    }

    func parts(_ decimal: Unicode.CLDR.Number.Decimal, _ data: Unicode.CLDR.Number.Data, currency: String? = nil) -> [Unicode.CLDR.Number.Part] {
        let pattern = data.pattern
        var integer = decimal.integerDigits.map { Character(String($0)) }
        let minimumInteger = Int(clamping: minimumIntegerDigits ?? pattern.minimumIntegerDigits)
        if integer.count < minimumInteger {
            integer = Array(repeating: "0", count: minimumInteger - integer.count) + integer
        }
        if integer.isEmpty, decimal.fractionDigits.isEmpty {
            integer = ["0"]
        }
        var body: [Unicode.CLDR.Number.Part] = []
        for (index, group) in groups(data.localized(String(integer)), data).enumerated() {
            if index > 0 {
                body.append(.group(data.symbols.group))
            }
            body.append(.integer(group))
        }
        let fraction = decimal.fractionDigits.map(String.init).joined()
        if !fraction.isEmpty {
            body.append(.decimal(data.symbols.decimal))
            body.append(.fraction(data.localized(fraction)))
        }
        return signed(body, negative: decimal.isNegative, zero: decimal.isZero, data, currency: currency)
    }

    func groups(_ integer: String, _ data: Unicode.CLDR.Number.Data) -> [String] {
        guard let grouping = data.pattern.grouping else {
            return [integer]
        }
        let minimum: Int? =
            switch self.grouping {
            case .auto: Int(clamping: data.minimumGroupingDigits)
            case .always: 1
            case .min2: max(2, Int(clamping: data.minimumGroupingDigits))
            case .never: nil
            }
        let digits = Array(integer)
        let primary = Int(clamping: grouping.primary)
        let secondary = Int(clamping: grouping.secondary)
        guard let minimum, digits.count >= primary + minimum else {
            return [integer]
        }
        var groups: [String] = [String(digits.suffix(primary))]
        var end = digits.count - primary
        while end > 0 {
            let start = max(0, end - secondary)
            groups.insert(String(digits[start..<end]), at: 0)
            end = start
        }
        return groups
    }

    func signed(_ body: [Unicode.CLDR.Number.Part], negative: Bool, zero: Bool, _ data: Unicode.CLDR.Number.Data, currency: String?) -> [Unicode.CLDR.Number.Part] {
        let pattern = data.pattern
        let shown: Unicode.CLDR.Number.Pattern.Affix? =
            switch sign {
            case .auto: negative ? .minusSign : nil
            case .always: negative ? .minusSign : .plusSign
            case .exceptZero: zero ? nil : negative ? .minusSign : .plusSign
            case .negative: negative && !zero ? .minusSign : nil
            case .never: nil
            }
        let affixes: Unicode.CLDR.Number.Pattern.Affixes
        switch shown {
        case .minusSign:
            affixes =
                pattern.negative
                ?? Unicode.CLDR.Number.Pattern.Affixes(prefix: [.minusSign] + pattern.positive.prefix, suffix: pattern.positive.suffix)

        case .plusSign:
            affixes =
                pattern.negative.map {
                    Unicode.CLDR.Number.Pattern.Affixes(
                        prefix: $0.prefix.map { $0 == .minusSign ? .plusSign : $0 },
                        suffix: $0.suffix.map { $0 == .minusSign ? .plusSign : $0 }
                    )
                }
                ?? Unicode.CLDR.Number.Pattern.Affixes(prefix: [.plusSign] + pattern.positive.prefix, suffix: pattern.positive.suffix)

        case .text, .currency, .none:
            affixes = pattern.positive
        }
        return spaced(render(affixes.prefix, data, currency) + body + render(affixes.suffix, data, currency))
    }

    func render(_ pieces: [Unicode.CLDR.Number.Pattern.Affix], _ data: Unicode.CLDR.Number.Data, _ currency: String?) -> [Unicode.CLDR.Number.Part] {
        pieces.map { piece in
            switch piece {
            case .text(let text): .literal(text)
            case .minusSign: .minusSign(data.symbols.minusSign)
            case .plusSign: .plusSign(data.symbols.plusSign)
            case .currency: .currency(currency ?? "¤")
            }
        }
    }

    func spaced(_ parts: [Unicode.CLDR.Number.Part]) -> [Unicode.CLDR.Number.Part] {
        var result: [Unicode.CLDR.Number.Part] = []
        for (index, part) in parts.enumerated() {
            if case .currency(let symbol) = part {
                let before = index > 0 && parts[index - 1].isDigits
                let after = index + 1 < parts.count && parts[index + 1].isDigits
                if before, let last = symbol.last, last.isSpacedFromDigits {
                    result.append(.literal("\u{A0}"))
                }
                result.append(part)
                if after, let first = symbol.first, first.isSpacedFromDigits {
                    result.append(.literal("\u{A0}"))
                }
            } else {
                result.append(part)
            }
        }
        return result
    }
}

extension Unicode.CLDR.Number.Part {

    var isDigits: Bool {
        if case .integer = self {
            true
        } else {
            false
        }
    }
}

extension Character {

    var isSpacedFromDigits: Bool {
        switch unicodeScalars.first?.properties.generalCategory {
        case .mathSymbol, .currencySymbol, .modifierSymbol, .otherSymbol, .spaceSeparator, .lineSeparator, .paragraphSeparator:
            false

        default:
            true
        }
    }
}
