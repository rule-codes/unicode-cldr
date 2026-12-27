extension Substring {

    mutating func removeField(before separator: Unicode.Scalar) -> Substring {
        let separator = UInt8(truncatingIfNeeded: separator.value)
        guard let end = utf8.firstIndex(of: separator) else {
            defer { self = "" }
            return self
        }
        let field = self[..<end]
        self = Substring(utf8[end...].dropFirst())
        return field
    }
}
