import Testing
import Unicode_CLDR

@Suite struct `Unicode.CLDR.Skeleton Tests` {

    @Test(arguments: [
        (Unicode.CLDR.Date.Skeleton.y, "2027"), (.yM, "5-2027"), (.yMd, "3-5-2027"), (.yMMM, "mei 2027"),
        (.yMMMEd, "ma 3 mei 2027"), (.yMMMMEd, "ma 3 mei 2027"), (.MMM, "mei"), (.MMMM, "mei"), (.MMMd, "3 mei"),
        (.MMMMd, "3 mei"), (.MMMEd, "ma 3 mei"),
    ])
    func `a named date skeleton gives its fields`(skeleton: Unicode.CLDR.Date.Skeleton, text: String) throws {
        let date = try ISO.`8601`.`1`.CalendarDate(year: 2027, month: 5, day: 3)
        #expect(date.formatted(skeleton: skeleton, in: .nl) == text)
    }

    @Test(arguments: [
        (Unicode.CLDR.Time.Skeleton.j, "15"), (.jm, "15:04"), (.jms, "15:04:05"), (.hm, "3:04 p.m."), (.hms, "3:04:05 p.m."),
        (.Hm, "15:04"), (.Hms, "15:04:05"), (.ms, "04:05"),
    ])
    func `a named time skeleton gives its fields`(skeleton: Unicode.CLDR.Time.Skeleton, text: String) throws {
        let time = try ISO.`8601`.`1`.Time(hour: 15, minute: 4, second: 5)
        #expect(time.formatted(skeleton: skeleton, in: .nl) == text)
    }
}
