import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Same-package layer guard.
///
/// `lib/domain/**` — no Flutter, no local storage (`sqflite` / `hive`).
/// `lib/ui/**` — no local storage (`sqflite` / `hive`), no `data/models/` storage types.
void main() {
  final storageImport = RegExp(
    r'''^\s*(?:import|export)\s+['"]package:(?:sqflite|hive(?:_flutter)?)(?:/|['"])''',
    multiLine: true,
  );
  final flutterImport = RegExp(
    r'''^\s*(?:import|export)\s+['"]package:flutter/''',
    multiLine: true,
  );
  final dataModelImport = RegExp(
    r"package:sahyak_customer/data/models/",
  );

  test('domain has no Flutter or storage imports', () {
    final root = _libRoot();
    final violations = <String>[];
    for (final file in _dartFiles(Directory('${root.path}/domain'))) {
      final rel = _rel(root, file);
      final src = file.readAsStringSync();
      if (storageImport.hasMatch(src)) violations.add('$rel imports storage');
      if (flutterImport.hasMatch(src)) violations.add('$rel imports Flutter');
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('ui has no storage imports', () {
    final root = _libRoot();
    final ui = Directory('${root.path}/ui');
    if (!ui.existsSync()) return;
    final violations = <String>[];
    for (final file in _dartFiles(ui)) {
      if (storageImport.hasMatch(file.readAsStringSync())) {
        violations.add(_rel(root, file));
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('ui does not import data/models storage types', () {
    final root = _libRoot();
    final ui = Directory('${root.path}/ui');
    if (!ui.existsSync()) return;
    final violations = <String>[];
    for (final file in _dartFiles(ui)) {
      if (dataModelImport.hasMatch(file.readAsStringSync())) {
        violations.add(_rel(root, file));
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}

Directory _libRoot() {
  var dir = Directory.current;
  while (true) {
    final lib = Directory('${dir.path}/lib');
    final pubspec = File('${dir.path}/pubspec.yaml');
    if (lib.existsSync() && pubspec.existsSync()) return lib;
    final parent = dir.parent;
    if (parent.path == dir.path) {
      fail('Could not find App lib/ from ${Directory.current.path}');
    }
    dir = parent;
  }
}

Iterable<File> _dartFiles(Directory dir) {
  if (!dir.existsSync()) return const [];
  return dir
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'));
}

String _rel(Directory libRoot, File file) {
  return file.path
      .substring(libRoot.path.length)
      .replaceAll(r'\', '/')
      .replaceFirst(RegExp('^/'), 'lib/');
}
