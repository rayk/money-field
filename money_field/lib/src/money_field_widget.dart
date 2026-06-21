import 'package:abc_accounting/abc_accounting.dart';
import 'package:flutter/material.dart';

import 'money_action.dart';
import 'money_format.dart';

/// A reusable amount-entry widget: a text field plus Deposit/Withdraw buttons.
///
/// On a button press it parses the field through [format] (default
/// [PlainMoneyFormat]) and invokes [onSubmit] with the [Money] amount and the
/// chosen [MoneyAction]. The field (`amount`) and buttons (`deposit`, `withdraw`)
/// carry stable keys so callers and tests can target them.
class MoneyField extends StatefulWidget {
  const MoneyField({super.key, required this.onSubmit, this.format});

  /// Called with the parsed amount and the action when a button is pressed.
  final void Function(Money amount, MoneyAction action) onSubmit;

  /// The format/parse contract; defaults to [PlainMoneyFormat].
  final MoneyFormat? format;

  @override
  State<MoneyField> createState() => _MoneyFieldState();
}

class _MoneyFieldState extends State<MoneyField> {
  final _controller = TextEditingController(text: '0');
  late final MoneyFormat _format = widget.format ?? PlainMoneyFormat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit(MoneyAction action) =>
      widget.onSubmit(_format.parse(_controller.text), action);

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            key: const Key('amount'),
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'amount'),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              ElevatedButton(
                key: const Key('deposit'),
                onPressed: () => _submit(MoneyAction.deposit),
                child: const Text('Deposit'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                key: const Key('withdraw'),
                onPressed: () => _submit(MoneyAction.withdraw),
                child: const Text('Withdraw'),
              ),
            ],
          ),
        ],
      );
}
