import 'package:abc_accounting/abc_accounting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:money_field/money_field.dart';
import 'package:patrol_finders/patrol_finders.dart';

import '../support/recorder.dart';

/// Usage: a withdrawal of 120 is submitted
Future<void> aWithdrawalOf120IsSubmitted(PatrolTester $) async {
  expect(recorder.amount, const Money(120));
  expect(recorder.action, MoneyAction.withdraw);
}
