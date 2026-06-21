import 'package:patrol_finders/patrol_finders.dart';

import '../support/pump_field.dart';

/// Usage: a money field
Future<void> aMoneyField(PatrolTester $) async {
  await pumpMoneyField($);
}
