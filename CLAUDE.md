# App-Sahyak-Customer — Coding Standards & Quality Gates

> Surface: Flutter Native Customer Mobile App (`in.sahyak.customer`)

## Commands

- Run analyzer: `flutter analyze`
- Run architecture tests: `flutter test test/architecture`
- Run size check: `node scripts/check-size.mjs`

## Standards Gate
- UI files <= 400 lines
- Service/data files <= 200 lines
- Layered imports strictly enforced by `test/architecture/import_boundaries_test.dart`
- 100% Light mode default (zero forced dark mode)
