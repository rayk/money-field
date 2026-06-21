/// `money_field` — a reusable Flutter widget for entering a monetary amount and
/// submitting a deposit/withdraw action, with a pluggable [MoneyFormat] contract.
///
/// The **Flutter-package** exemplar of the bounded-package pattern: a
/// token-guarded contract ([MoneyFormat]) with a default implementation, a
/// widget that depends on it, and a `contractVersion`. Its conformance kit lives
/// in `contracts_for_money_field`. `account_app` imports this package.
library;

export 'src/contract_version.dart';
export 'src/money_action.dart';
export 'src/money_field_widget.dart';
export 'src/money_format.dart';
