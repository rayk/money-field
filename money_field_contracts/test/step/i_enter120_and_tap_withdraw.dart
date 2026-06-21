import 'package:flutter/material.dart';
import 'package:patrol_finders/patrol_finders.dart';

/// Usage: I enter 120 and tap withdraw
Future<void> iEnter120AndTapWithdraw(PatrolTester $) async {
  await $(const Key('amount')).enterText('120');
  await $(const Key('withdraw')).tap();
}
