public import BCP_47

extension BinaryInteger {

    public func formatted(_ format: CLDR.Number.Format, in tag: BCP47.Tag) -> String {
        CLDR.Number.Decimal(self).formatted(format, in: tag)
    }
}
