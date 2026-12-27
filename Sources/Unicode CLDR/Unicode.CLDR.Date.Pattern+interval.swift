import ISO_8601_1

extension Unicode.CLDR.Date.Pattern {

    func halves() -> (first: Unicode.CLDR.Date.Pattern, second: Unicode.CLDR.Date.Pattern)? {
        var seen: Set<Field> = []
        for (index, element) in elements.enumerated() {
            guard case .field(let field, _) = element else {
                continue
            }
            if !seen.insert(field).inserted {
                return (
                    Self(text: "", elements: Array(elements[..<index])),
                    Self(text: "", elements: Array(elements[index...]))
                )
            }
        }
        return nil
    }
}

extension Unicode.CLDR.Record {

    func interval(
        from start: ISO.`8601`.`1`.CalendarDate,
        to end: ISO.`8601`.`1`.CalendarDate,
        _ skeleton: Unicode.CLDR.Date.Skeleton
    ) -> String? {
        guard let single = self.skeleton(skeleton) else {
            return nil
        }
        guard start != end else {
            return single.format(start, self)
        }
        let difference: Unicode.CLDR.Date.Difference =
            start.year != end.year ? .year : start.month != end.month ? .month : .day
        if let halves = interval(skeleton, difference: difference)?.halves() {
            return halves.first.format(start, self) + halves.second.format(end, self)
        }
        return intervalFallback.map { Unicode.CLDR.List.Pattern.substitute($0, single.format(start, self), single.format(end, self)) }
    }
}
