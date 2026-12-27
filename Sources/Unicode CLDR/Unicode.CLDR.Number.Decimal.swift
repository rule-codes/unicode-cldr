extension Unicode.CLDR.Number {

    public struct Decimal: Sendable, Hashable {

        public let isNegative: Bool

        var digits: Digits

        var point: Int

        init(negative: Bool, digits: Digits, point: Int) {
            let zeros = digits.leadingZeros
            let shown = zeros > 0 ? digits.dropFirst(zeros) : digits
            self.isNegative = negative
            self.digits = shown
            self.point = shown.isEmpty ? min(point &- zeros, 0) : point &- zeros
        }
    }
}

extension Unicode.CLDR.Number.Decimal {

    public init(_ value: some BinaryInteger) {
        var magnitude = value.magnitude
        var digits = Digits()
        while UInt64(exactly: magnitude) == nil {
            digits.append(UInt8(truncatingIfNeeded: magnitude % 10))
            magnitude /= 10
        }
        var rest = UInt64(truncatingIfNeeded: magnitude)
        while rest > 0 {
            digits.append(UInt8(truncatingIfNeeded: rest % 10))
            rest /= 10
        }
        digits.reverse()
        self.init(negative: value < 0, digits: digits, point: digits.count)
    }

    public init?(_ value: Double) {
        var parsed: Parsed
        do throws(Error) {
            parsed = try Self.parse(value.magnitude.description, exponentLeadingZeros: true)
        } catch {
            return nil
        }
        while parsed.digits.last == 0, parsed.digits.count > parsed.point {
            parsed.digits.popLast()
        }
        self.init(negative: value.sign == .minus, digits: parsed.digits, point: parsed.point)
    }

    public init(_ text: some StringProtocol) throws(Error) {
        let parsed = try Self.parse(text, exponentLeadingZeros: false)
        self.init(negative: parsed.negative, digits: parsed.digits, point: parsed.point)
    }

    typealias Parsed = (negative: Bool, digits: Digits, point: Int)

    static func parse(_ text: some StringProtocol, exponentLeadingZeros: Bool) throws(Error) -> Parsed {
        var rest = Substring(text).utf8
        let negative = skip(45, in: &rest)
        var digits = Digits()
        guard let leading = digit(in: &rest) else {
            throw .missingDigits
        }
        if leading != 0 {
            digits.append(leading)
        }
        while let value = digit(in: &rest) {
            guard leading != 0 else {
                throw .leadingZero
            }
            digits.append(value)
        }
        var point = digits.count
        if skip(46, in: &rest) {
            guard var value = digit(in: &rest) else {
                throw .missingDigits
            }
            while true {
                if value != 0 || !digits.isEmpty {
                    digits.append(value)
                } else {
                    point &-= 1
                }
                guard let next = digit(in: &rest) else {
                    break
                }
                value = next
            }
        }
        if skip(101, in: &rest) || skip(69, in: &rest) {
            let isBelow = skip(45, in: &rest)
            if !isBelow {
                _ = skip(43, in: &rest)
            }
            let shift = try exponent(in: &rest, leadingZeros: exponentLeadingZeros)
            point = isBelow ? point &- shift : point &+ shift
        }
        if let character = Substring(rest).first {
            throw .unexpected(character)
        }
        return (negative, digits, point)
    }

    private static func digit(in rest: inout Substring.UTF8View) -> UInt8? {
        guard let byte = rest.first, byte >= 48, byte < 58 else {
            return nil
        }
        rest = rest.dropFirst()
        return byte - 48
    }

    private static func skip(_ byte: UInt8, in rest: inout Substring.UTF8View) -> Bool {
        guard rest.first == byte else {
            return false
        }
        rest = rest.dropFirst()
        return true
    }

    private static func exponent(in rest: inout Substring.UTF8View, leadingZeros: Bool) throws(Error) -> Int {
        guard let leading = digit(in: &rest) else {
            throw .missingDigits
        }
        var exponent = UInt(leading)
        var isOutOfRange = false
        while let value = digit(in: &rest) {
            guard leadingZeros || leading != 0 else {
                throw .leadingZero
            }
            if exponent < 100_000 {
                exponent = exponent * 10 + UInt(value)
            } else {
                isOutOfRange = true
            }
        }
        guard !isOutOfRange else {
            throw .exponentOutOfRange
        }
        return Int(clamping: exponent)
    }
}

extension Unicode.CLDR.Number.Decimal {

    public var isZero: Bool {
        digits.isEmpty
    }

    public var integerDigits: [UInt8] {
        stride(from: 0, to: integerCount, by: 1).map(digits.digit(at:))
    }

    public var fractionDigits: [UInt8] {
        stride(from: 0, to: fractionCount, by: 1).map(fractionDigit)
    }

    var integerCount: Int {
        max(0, point)
    }

    var fractionCount: Int {
        max(0, digits.count &- point)
    }

    func fractionDigit(_ index: Int) -> UInt8 {
        digits.digit(at: point &+ index)
    }
}

extension Unicode.CLDR.Number.Decimal {

    func rounded(fractionDigits count: Int, increment: UInt = 1, _ mode: Unicode.CLDR.Number.Format.Rounding) -> Self {
        let unit = max(1, increment)
        let step = UInt128(unit)
        let count = unit == 1 ? min(count, fractionCount) : count
        let cut = point &+ count
        var kept = Digits()
        var remainder: UInt = 0
        var isOdd = false
        for position in stride(from: 0, to: cut, by: 1) {
            let digit = digits.digit(at: position)
            kept.append(digit)
            let (quotient, rest) = (UInt128(remainder) * 10 + UInt128(digit)).quotientAndRemainder(dividingBy: step)
            isOdd = quotient % 2 == 1
            remainder = UInt(truncatingIfNeeded: rest)
        }
        let discarded = digits.digit(at: cut)
        let isExact = digits.isZero(from: cut &+ 1)
        guard remainder != 0 || discarded != 0 || !isExact else {
            return Self(negative: isNegative, digits: kept, point: kept.count &- count)
        }
        let doubled = UInt128(remainder) * 2 + (discarded >= 5 ? 1 : 0)
        let isBeyond = !isExact || (discarded != 0 && discarded != 5)
        let isAbove = doubled > step || (doubled == step && isBeyond)
        let isTie = doubled == step && !isBeyond
        let isAway =
            switch mode {
            case .ceil: !isNegative
            case .floor: isNegative
            case .expand: true
            case .trunc: false
            case .halfCeil: isAbove || (isTie && !isNegative)
            case .halfFloor: isAbove || (isTie && isNegative)
            case .halfExpand: isAbove || isTie
            case .halfTrunc: isAbove
            case .halfEven: isAbove || (isTie && isOdd)
            }
        kept.subtract(remainder)
        if isAway {
            kept.add(unit)
        }
        return Self(negative: isNegative, digits: kept, point: kept.count &- count)
    }

    func rounded(significantDigits count: Int, _ mode: Unicode.CLDR.Number.Format.Rounding) -> Self {
        isZero ? self : rounded(fractionDigits: count &- point, mode)
    }

    func trimmed(toFractionDigits minimum: Int) -> Self {
        var copy = self
        if isZero {
            copy.point = max(point, 0 &- minimum)
        }
        while copy.fractionCount > minimum, copy.digits.last == 0 {
            copy.digits.popLast()
        }
        return copy
    }

    func padded(toFractionDigits minimum: Int) -> Self {
        var copy = self
        if isZero {
            copy.point = min(point, 0 &- minimum)
        }
        while copy.fractionCount < minimum {
            copy.digits.append(0)
        }
        return copy
    }

    func trimmed(toSignificantDigits minimum: Int) -> Self {
        var copy = self
        while copy.digits.count > minimum, copy.digits.count > copy.point, copy.digits.last == 0 {
            copy.digits.popLast()
        }
        return copy
    }

    func padded(toSignificantDigits minimum: Int) -> Self {
        var copy = self
        if isZero {
            copy.point = min(point, 1 &- minimum)
            return copy
        }
        while copy.digits.count < minimum {
            copy.digits.append(0)
        }
        return copy
    }
}
