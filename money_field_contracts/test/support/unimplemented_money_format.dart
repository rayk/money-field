import 'package:money_field/money_field.dart';

/// A not-yet-implemented [MoneyFormat]: every member throws `UnimplementedError`.
/// Used to prove the widget is honestly red without a format implementation.
final class UnimplementedMoneyFormat extends MoneyFormat {
  UnimplementedMoneyFormat() : super(token: MoneyFormat.token);
}
