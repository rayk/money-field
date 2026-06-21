import 'package:abc_accounting/abc_accounting.dart';

/// The format/parse **contract** for a [MoneyField](money_field_widget.dart) —
/// a token-guarded base in the style of the bounded-package standard.
///
/// Implementations must `extend MoneyFormat` and pass [token]; a class that only
/// `implements` it fails [verify]. Members default to throwing, so the stub is
/// intrinsic (see the conformance kit's honest-red test) and a member added later
/// stays additive. This is the widget's overridable seam.
abstract class MoneyFormat {
  MoneyFormat({required Object token}) {
    _tokens[this] = token;
  }

  static final Expando<Object> _tokens = Expando<Object>('MoneyFormat.token');
  static final Object _token = Object();

  /// The shared token a concrete [MoneyFormat] must pass to its `super`.
  static Object get token => _token;

  /// Throws unless [instance] was constructed by `extend`ing this base.
  static void verify(MoneyFormat instance) {
    if (!identical(_tokens[instance], _token)) {
      throw AssertionError(
        'A MoneyFormat must `extend MoneyFormat` and pass `MoneyFormat.token`; '
        '${instance.runtimeType} did not.',
      );
    }
  }

  /// Render [amount] for display in the field.
  String format(Money amount) => throw UnimplementedError();

  /// Parse user [text] into a [Money]. Invalid input yields [Money.zero].
  Money parse(String text) => throw UnimplementedError();
}

/// The default plain format: minor units as a base-10 integer.
final class PlainMoneyFormat extends MoneyFormat {
  PlainMoneyFormat() : super(token: MoneyFormat.token);

  @override
  String format(Money amount) => '${amount.minorUnits}';

  @override
  Money parse(String text) => Money(int.tryParse(text.trim()) ?? 0);
}
