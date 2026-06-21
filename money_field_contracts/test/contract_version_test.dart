import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:money_field/money_field.dart' show contractVersion;

/// 3-way version guard: the package's version, this kit's version, and the
/// runtime `contractVersion` must all agree. Run from the
/// `money_field_contracts/` directory.
String _versionOf(String path) {
  final file = File(path);
  if (!file.existsSync()) {
    fail('cannot find $path (run from the money_field_contracts/ directory)');
  }
  final match = RegExp(r'^version:\s*(\S+)', multiLine: true)
      .firstMatch(file.readAsStringSync());
  if (match == null) fail('no `version:` in $path');
  return match.group(1)!;
}

void main() {
  final kit = _versionOf('pubspec.yaml');
  final pkg = _versionOf('../money_field/pubspec.yaml');

  test('package version == contract (kit) version', () => expect(pkg, kit));
  test('runtime contractVersion == contract (kit) version',
      () => expect(contractVersion, kit));
  test('runtime contractVersion == package version',
      () => expect(contractVersion, pkg));
}
