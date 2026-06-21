import 'package:flutter/material.dart';
import 'package:patrol_finders/patrol_finders.dart';

/// Usage: I enter 500 and tap deposit
Future<void> iEnter500AndTapDeposit(PatrolTester $) async {
  await $(const Key('amount')).enterText('500');
  await $(const Key('deposit')).tap();
}
