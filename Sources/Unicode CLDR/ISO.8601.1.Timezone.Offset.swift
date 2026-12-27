import ISO_8601_1

extension ISO.`8601`.`1`.Timezone.Offset {

    var minutes: Int {
        (seconds < 0 ? 0 &- seconds : seconds) / 60
    }
}
