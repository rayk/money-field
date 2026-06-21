// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:patrol_finders/patrol_finders.dart';

import './step/a_money_field.dart';
import './step/i_enter500_and_tap_deposit.dart';
import './step/a_deposit_of500_is_submitted.dart';
import './step/i_enter120_and_tap_withdraw.dart';
import './step/a_withdrawal_of120_is_submitted.dart';

void main() {
  group('''Money field''', () {
    patrolWidgetTest('''Submitting a deposit''', ($) async {
      await aMoneyField($);
      await iEnter500AndTapDeposit($);
      await aDepositOf500IsSubmitted($);
    });
    patrolWidgetTest('''Submitting a withdrawal''', ($) async {
      await aMoneyField($);
      await iEnter120AndTapWithdraw($);
      await aWithdrawalOf120IsSubmitted($);
    });
  });
}
