extension Unicode.CLDR.Number.Decimal {

    struct Digits: Sendable {

        private var inline = InlineArray<24, UInt8>(repeating: 0)

        private var used = 0

        private var overflow: [UInt8] = []

        init() {}
    }
}

extension Unicode.CLDR.Number.Decimal.Digits {

    var count: Int {
        overflow.isEmpty ? used : overflow.count
    }

    var isEmpty: Bool {
        count == 0
    }

    var last: UInt8? {
        isEmpty ? nil : digit(at: count &- 1)
    }

    func digit(at position: Int) -> UInt8 {
        guard position >= 0 else {
            return 0
        }
        return if overflow.isEmpty {
            position < inline.count ? inline[position] : 0
        } else {
            position < overflow.count ? overflow[position] : 0
        }
    }

    mutating func append(_ digit: UInt8) {
        if overflow.isEmpty, used < inline.count {
            inline[used] = digit
            used += 1
            return
        }
        if overflow.isEmpty {
            overflow.reserveCapacity(48)
            for index in inline.indices {
                overflow.append(inline[index])
                inline[index] = 0
            }
            used = 0
        }
        overflow.append(digit)
    }

    @discardableResult
    mutating func popLast() -> UInt8? {
        guard overflow.isEmpty else {
            return overflow.popLast()
        }
        guard used > 0 else {
            return nil
        }
        used -= 1
        let digit = inline[used]
        inline[used] = 0
        return digit
    }

    mutating func reverse() {
        guard overflow.isEmpty else {
            overflow.reverse()
            return
        }
        var reversed = Self()
        while let digit = popLast() {
            reversed.append(digit)
        }
        self = reversed
    }

    func dropFirst(_ dropped: Int) -> Self {
        var rest = Self()
        for position in stride(from: dropped, to: count, by: 1) {
            rest.append(digit(at: position))
        }
        return rest
    }

    var leadingZeros: Int {
        var zeros = 0
        while zeros < count, digit(at: zeros) == 0 {
            zeros += 1
        }
        return zeros
    }

    func isZero(from start: Int) -> Bool {
        stride(from: max(0, start), to: count, by: 1).allSatisfy { digit(at: $0) == 0 }
    }
}

extension Unicode.CLDR.Number.Decimal.Digits {

    mutating func add(_ value: UInt) {
        var carry = value
        var low = Self()
        while carry > 0, let digit = popLast() {
            let total = UInt(digit) + carry % 10
            low.append(UInt8(truncatingIfNeeded: total % 10))
            carry = carry / 10 + total / 10
        }
        while carry > 0 {
            low.append(UInt8(truncatingIfNeeded: carry % 10))
            carry /= 10
        }
        while let digit = low.popLast() {
            append(digit)
        }
    }

    mutating func subtract(_ value: UInt) {
        var borrow = value
        var low = Self()
        while borrow > 0, let digit = popLast() {
            let left = Int(digit) - Int(UInt8(truncatingIfNeeded: borrow % 10))
            borrow = borrow / 10 + (left < 0 ? 1 : 0)
            low.append(UInt8(truncatingIfNeeded: left < 0 ? left &+ 10 : left))
        }
        while let digit = low.popLast() {
            append(digit)
        }
    }
}

extension Unicode.CLDR.Number.Decimal.Digits: Hashable {

    static func == (left: Self, right: Self) -> Bool {
        left.count == right.count && (0..<left.count).allSatisfy { left.digit(at: $0) == right.digit(at: $0) }
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(count)
        for position in 0..<count {
            hasher.combine(digit(at: position))
        }
    }
}
