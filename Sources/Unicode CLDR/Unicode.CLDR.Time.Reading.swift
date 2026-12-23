import ISO_8601_1

extension Unicode.CLDR.Time {

    struct Reading {

        let hour: Int

        let minute: Int

        let second: Int

        let nanoseconds: Int

        let offset: ISO.`8601`.`1`.Timezone.Offset?
    }
}

extension Unicode.CLDR.Time.Reading {

    init(_ time: ISO.`8601`.`1`.Time) {
        self.init(
            hour: time.hour,
            minute: time.minute ?? 0,
            second: time.second ?? 0,
            nanoseconds: time.nanoseconds,
            offset: time.offset
        )
    }

    init(_ value: ISO.`8601`.`1`.DateTime) {
        self.init(
            hour: value.hour,
            minute: value.minute,
            second: value.second,
            nanoseconds: value.nanoseconds,
            offset: value.offset
        )
    }

    var isOnTheHour: Bool {
        minute == 0 && second == 0 && nanoseconds == 0
    }
}
