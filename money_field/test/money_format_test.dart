import 'package:abc_accounting/abc_accounting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:money_field/money_field.dart';

/// Inner-loop unit test of the package's default contract implementation.
void main() {
  final format = PlainMoneyFormat();

  test('PlainMoneyFormat round-trips minor units', () {
    expect(format.format(const Money(500)), '500');
    expect(format.parse('500'), const Money(500));
  });

  test('PlainMoneyFormat parses blank/invalid input as zero', () {
    expect(format.parse(''), Money.zero);
    expect(format.parse('  '), Money.zero);
    expect(format.parse('abc'), Money.zero);
  });

  test('PlainMoneyFormat passes the MoneyFormat token guard', () {
    expect(() => MoneyFormat.verify(format), returnsNormally);
  });
}
