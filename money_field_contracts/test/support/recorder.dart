import 'package:abc_accounting/abc_accounting.dart';
import 'package:money_field/money_field.dart';

/// Captures the last submission emitted by the `MoneyField` under test, so the
/// `Then` steps can assert what the widget reported. Reset by `pumpMoneyField`.
class SubmissionRecorder {
  Money? amount;
  MoneyAction? action;

  void record(Money amount, MoneyAction action) {
    this.amount = amount;
    this.action = action;
  }

  void reset() {
    amount = null;
    action = null;
  }
}

/// Shared across the step files for a single scenario.
final recorder = SubmissionRecorder();
