# HANDOFF: 003-live-device-qa-fixes / 1-device-qa

## Scope
- Fix 22px bottom overflow in `CitySelectorSheet` on `1080x2408` hardware (`isScrollControlled: true` + `SingleChildScrollView` bounded height).
- Fix `BookingsScreen` Previous tab `OutlinedButton` unbounded width crash inside `Row` (`minimumSize: Size(0, 36)` + `Expanded`/`Flexible` row layout).
- Add regression test covering `BookingsScreen` Previous tab and `CitySelectorSheet` in `test/widget_test.dart`.
