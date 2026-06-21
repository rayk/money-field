import 'package:flutter/material.dart';
import 'package:money_field/money_field.dart';
import 'package:patrol_finders/patrol_finders.dart';

import 'recorder.dart';

/// Pumps the [MoneyField] under test inside a minimal app, wiring its `onSubmit`
/// to the shared [recorder] — the conformance **seam**. Pass a [format] to
/// substitute the format/parse contract (the reference/unimplemented backends).
Future<void> pumpMoneyField(PatrolTester $, {MoneyFormat? format}) async {
  recorder.reset();
  await $.pumpWidgetAndSettle(
    MaterialApp(
      home: Scaffold(
        body: MoneyField(onSubmit: recorder.record, format: format),
      ),
    ),
  );
}
