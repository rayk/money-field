import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol_finders/patrol_finders.dart';

import 'support/pump_field.dart';
import 'support/unimplemented_money_format.dart';

/// The honest-red invariant for the widget package: with an unimplemented format
/// contract behind the seam, pressing a button parses the field and throws
/// `UnimplementedError`. This proves the contract would be red without an
/// implementation, so a green conformance run is meaningful.
void main() {
  patrolWidgetTest('the field is red over an UnimplementedMoneyFormat',
      ($) async {
    await pumpMoneyField($, format: UnimplementedMoneyFormat());
    await $(const Key('deposit')).tap();
    expect($.tester.takeException(), isA<UnimplementedError>());
  });
}
