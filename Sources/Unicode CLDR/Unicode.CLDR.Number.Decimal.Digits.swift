extension Unicode.CLDR.Number.Decimal {

    struct Digits: Sendable {

        private var inline = InlineArray<24, UInt8>(repeating: 0)

        private var overflow: [UInt8] = []

        private(set) var count = 0

        init() {}
    }
}

extension Unicode.CLDR.Number.Decimal.Digits {

    init(_ digits: some Swift.Sequence<UInt8>) {
        self.init()
        for digit in digits {
            append(digit)
        }
    }

    mutating func append(_ digit: UInt8) {
        if count < inline.count {
            inline[count] = digit
        } else {
            if count == inline.count {
                overflow.reserveCapacity(count * 2)
                for index in inline.indices {
                    overflow.append(inline[index])
                }
            }
            overflow.append(digit)
        }
        count += 1
    }

    mutating func removeLast() {
        precondition(count > 0)
        count -= 1
        if count > inline.count {
            overflow.removeLast()
        } else if count == inline.count {
            for index in inline.indices {
                inline[index] = overflow[index]
            }
            overflow = []
        }
    }

    mutating func removeFirst() {
        precondition(count > 0)
        for index in 1..<Swift.max(1, count) {
            self[index - 1] = self[index]
        }
        removeLast()
    }

    mutating func insertFirst(_ digit: UInt8) {
        append(digit)
        for index in (1..<count).reversed() {
            self[index] = self[index - 1]
        }
        self[0] = digit
    }
}

extension Unicode.CLDR.Number.Decimal.Digits: RandomAccessCollection, MutableCollection {

    var startIndex: Int {
        0
    }

    var endIndex: Int {
        count
    }

    subscript(position: Int) -> UInt8 {
        get {
            precondition(position >= 0 && position < count)
            return count > inline.count ? overflow[position] : inline[position]
        }
        set {
            precondition(position >= 0 && position < count)
            if count > inline.count {
                overflow[position] = newValue
            } else {
                inline[position] = newValue
            }
        }
    }
}

extension Unicode.CLDR.Number.Decimal.Digits: Hashable {

    static func == (left: Self, right: Self) -> Bool {
        left.elementsEqual(right)
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(count)
        for digit in self {
            hasher.combine(digit)
        }
    }
}
