import Cardinal

extension Unicode.CLDR.Number.Format {

    func rounded(_ decimal: Unicode.CLDR.Number.Decimal, _ pattern: Unicode.CLDR.Number.Pattern) -> Unicode.CLDR.Number.Decimal {
        let significant = minimumSignificantDigits != nil || maximumSignificantDigits != nil
        let minimumSignificant = max(1, Self.count(minimumSignificantDigits ?? 1))
        let maximumSignificant = max(minimumSignificant, Self.count(maximumSignificantDigits ?? 21))
        let minimumFraction = Self.count(minimumFractionDigits ?? pattern.minimumFractionDigits)
        let maximumFraction = max(minimumFraction, Self.count(maximumFractionDigits ?? pattern.maximumFractionDigits))
        let bySignificance = {
            decimal
                .rounded(significantDigits: maximumSignificant, rounding)
                .trimmed(toSignificantDigits: minimumSignificant)
                .padded(toSignificantDigits: minimumSignificant)
        }
        let byFraction = {
            decimal
                .rounded(fractionDigits: maximumFraction, increment: UInt(increment), rounding)
                .trimmed(toFractionDigits: minimumFraction)
                .padded(toFractionDigits: minimumFraction)
        }
        let result: Unicode.CLDR.Number.Decimal
        switch priority {
        case .auto:
            result = significant ? bySignificance() : byFraction()

        case .morePrecision, .lessPrecision:
            let significantPosition = maximumSignificant &- decimal.point
            let more = significantPosition >= maximumFraction
            result = (priority == .morePrecision) == more ? bySignificance() : byFraction()
        }
        guard trailingZeros == .stripIfInteger, result.digits.isZero(from: result.point) else {
            return result
        }
        return result.trimmed(toFractionDigits: 0)
    }

    static func count(_ digits: Cardinal) -> Int {
        min(Int(clamping: digits), .max / 4)
    }

    func parts(_ decimal: Unicode.CLDR.Number.Decimal, _ data: Unicode.CLDR.Number.Data, symbol: String = "¤") -> [Unicode.CLDR.Number.Part] {
        let fractionCount = decimal.fractionCount
        let minimumInteger = max(fractionCount == 0 ? 1 : 0, Self.count(minimumIntegerDigits ?? data.pattern.minimumIntegerDigits))
        let count = max(decimal.integerCount, minimumInteger)
        return signed(negative: decimal.isNegative, zero: decimal.isZero, data, symbol: symbol, bodyCount: 2 &* count &+ 2) { body in
            integer(decimal, count: count, data, into: &body)
            guard fractionCount > 0 else {
                return
            }
            var fraction = ""
            for index in 0..<fractionCount {
                fraction.append(data.digit(decimal.fractionDigit(index)))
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
        var sizes: (primary: Int, secondary: Int)?
        if let grouping = data.pattern.grouping, let minimum {
            let primary = Int(clamping: grouping.primary)
            if count &- primary >= minimum {
                sizes = (primary, Int(clamping: grouping.secondary))
            }
        }
        let padding = count &- decimal.integerCount
        var group = ""
        for index in stride(from: 0, to: count, by: 1) {
            group.append(data.digit(decimal.digits.digit(at: index &- padding)))
            let rest = count &- index &- 1
            if let sizes, rest >= sizes.primary, (rest &- sizes.primary).isMultiple(of: sizes.secondary) {
                body.append(spaced: .integer(group))
                body.append(.group(data.symbols.group))
                group = ""
            }
        }
        body.append(spaced: .integer(group))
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
        parts.reserveCapacity(bodyCount &+ affixes.prefix.count &+ affixes.suffix.count &+ 3)
        if let leading {
            parts.append(render(leading, data, symbol))
        }
        func append(_ pieces: [Unicode.CLDR.Number.Pattern.Affix]) {
            for piece in pieces {
                parts.append(spaced: render(plus && piece == .minusSign ? .plusSign : piece, data, symbol))
            }
        }
        append(affixes.prefix)
        body(&parts)
        append(affixes.suffix)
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
}

extension [Unicode.CLDR.Number.Part] {

    mutating func append(spaced part: Unicode.CLDR.Number.Part) {
        let symbolEnd: Character? =
            switch (last, part) {
            case (.currency(let symbol), .integer): symbol.last
            case (.integer, .currency(let symbol)), (.fraction, .currency(let symbol)): symbol.first
            default: nil
            }
        if symbolEnd?.isSpacedFromDigits == true {
            append(.literal("\u{A0}"))
        }
        append(part)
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
