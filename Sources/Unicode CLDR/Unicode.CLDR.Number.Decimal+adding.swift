extension Unicode.CLDR.Number.Decimal {

    public func adding(_ other: Self) -> Self {
        let scale = max(fractionCount, other.fractionCount)
        let width = max(integerCount, other.integerCount)
        let isSum = isNegative == other.isNegative
        let isSmaller = !isSum && isNearerZero(than: other, width: width, scale: scale)
        let (larger, smaller) = isSmaller ? (other, self) : (self, other)
        var digits = Digits()
        var carry: UInt8 = 0
        for index in stride(from: 0, to: scale &+ width, by: 1) {
            let place = scale &- 1 &- index
            let upper = Int(larger.fractionDigit(place))
            let lower = Int(smaller.fractionDigit(place)) + Int(carry)
            let total = isSum ? upper + lower : upper - lower
            carry = total > 9 || total < 0 ? 1 : 0
            digits.append(UInt8(truncatingIfNeeded: (total + 10) % 10))
        }
        if carry > 0 {
            digits.append(carry)
        }
        digits.reverse()
        return Self(negative: larger.isNegative && !digits.isZero(from: 0), digits: digits, point: digits.count &- scale)
    }

    public func adding(_ value: some BinaryInteger) -> Self {
        adding(Self(value))
    }

    private func isNearerZero(than other: Self, width: Int, scale: Int) -> Bool {
        for place in stride(from: 0 &- width, to: scale, by: 1) where fractionDigit(place) != other.fractionDigit(place) {
            return fractionDigit(place) < other.fractionDigit(place)
        }
        return false
    }
}
