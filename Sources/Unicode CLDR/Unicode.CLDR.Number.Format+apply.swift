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
        guard trailingZeros == .stripIfInteger, (0..<result.fractionCount).allSatisfy({ result.fractionDigit($0) == 0 }) else {
            return result
        }
        return result.trimmed(toFractionDigits: 0)
    }

    func parts(_ decimal: Unicode.CLDR.Number.Decimal, _ data: Unicode.CLDR.Number.Data, symbol: String = "¤") -> [Unicode.CLDR.Number.Part] {
        let minimumInteger = Int(clamping: minimumIntegerDigits ?? data.pattern.minimumIntegerDigits)
        let fractionCount = decimal.fractionCount
        var count = max(decimal.integerCount, minimumInteger)
        if count == 0, fractionCount == 0 {
            count = 1
        }
        return signed(negative: decimal.isNegative, zero: decimal.isZero, data, symbol: symbol, bodyCount: 2 * count + 2) { body in
            integer(decimal, count: count, data, into: &body)
            guard fractionCount > 0 else {
                return
            }
            var fraction = ""
            for index in 0..<fractionCount {
                fraction.append(data.digits[Int(decimal.fractionDigit(index))])
            }
            body.append(.decimal(data.symbols.decimal))
            body.append(.fraction(fraction))
        }
    }

    func integer(
        _ decimal: Unicode.CLDR.Number.Decimal,
        count: Int,
        _ data: Unicode.CLDR.Number.Data,
        into body: inout [Unicode.CLDR.Number.Part]
    ) {
        let minimum: Int? =
            switch grouping {
            case .auto: Int(clamping: data.minimumGroupingDigits)
            case .always: 1
            case .min2: max(2, Int(clamping: data.minimumGroupingDigits))
            case .never: nil
            }
        var primary = 0
        var secondary = 1
        if let sizes = data.pattern.grouping, let minimum, count >= Int(clamping: sizes.primary) + minimum {
            primary = Int(clamping: sizes.primary)
            secondary = max(1, Int(clamping: sizes.secondary))
        }
        let padding = count - decimal.integerCount
        var group = ""
        for index in 0..<count {
            group.append(data.digits[index < padding ? 0 : Int(decimal.integerDigit(index - padding))])
            let rest = count - index - 1
            if primary > 0, rest >= primary, (rest - primary) % secondary == 0 {
                body.append(.integer(group))
                body.append(.group(data.symbols.group))
                group = ""
            }
        }
        body.append(.integer(group))
    }

    func signed(
        negative: Bool,
        zero: Bool,
        _ data: Unicode.CLDR.Number.Data,
        symbol: String,
        bodyCount: Int,
        body: (inout [Unicode.CLDR.Number.Part]) -> Void
    ) -> [Unicode.CLDR.Number.Part] {
        let pattern = data.pattern
        let shown: Unicode.CLDR.Number.Pattern.Affix? =
            switch sign {
            case .auto: negative ? .minusSign : nil
            case .always: negative ? .minusSign : .plusSign
            case .exceptZero: zero ? nil : negative ? .minusSign : .plusSign
            case .negative: negative && !zero ? .minusSign : nil
            case .never: nil
            }
        var affixes = pattern.positive
        var leading: Unicode.CLDR.Number.Pattern.Affix?
        var plus = false
        switch shown {
        case .minusSign:
            if let negative = pattern.negative {
                affixes = negative
            } else {
                leading = .minusSign
            }

        case .plusSign:
            if let negative = pattern.negative {
                affixes = negative
                plus = true
            } else {
                leading = .plusSign
            }

        case .text, .currency, .none:
            break
        }
        var parts: [Unicode.CLDR.Number.Part] = []
        parts.reserveCapacity(bodyCount + affixes.prefix.count + affixes.suffix.count + 3)
        if let leading {
            parts.append(render(leading, data, symbol))
        }
        for piece in affixes.prefix {
            parts.append(render(plus && piece == .minusSign ? .plusSign : piece, data, symbol))
        }
        body(&parts)
        for piece in affixes.suffix {
            parts.append(render(plus && piece == .minusSign ? .plusSign : piece, data, symbol))
        }
        space(&parts)
        return parts
    }

    func render(
        _ piece: Unicode.CLDR.Number.Pattern.Affix,
        _ data: Unicode.CLDR.Number.Data,
        _ symbol: String
    ) -> Unicode.CLDR.Number.Part {
        switch piece {
        case .text(let text): .literal(text)
        case .minusSign: .minusSign(data.symbols.minusSign)
        case .plusSign: .plusSign(data.symbols.plusSign)
        case .currency: .currency(symbol)
        }
    }

    func space(_ parts: inout [Unicode.CLDR.Number.Part]) {
        var index = 0
        while index < parts.count {
            guard case .currency(let symbol) = parts[index] else {
                index += 1
                continue
            }
            let before = index > 0 && parts[index - 1].isDigits
            let after = index + 1 < parts.count && parts[index + 1].isDigits
            if after, let first = symbol.first, first.isSpacedFromDigits {
                parts.insert(.literal("\u{A0}"), at: index + 1)
            }
            if before, let last = symbol.last, last.isSpacedFromDigits {
                parts.insert(.literal("\u{A0}"), at: index)
                index += 1
            }
            index += 1
        }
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
