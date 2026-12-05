public import IETF_BCP_47

extension BinaryInteger {

    public func formatted(_ format: Unicode.CLDR.Number.Format, in tag: IETF.BCP.`47`.Tag) -> String {
        Unicode.CLDR.Number.Decimal(self).formatted(format, in: tag)
    }
}
