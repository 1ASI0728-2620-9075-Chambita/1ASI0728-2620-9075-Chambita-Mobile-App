import 'package:flutter/material.dart';

import '../../core/widgets/common.dart';

/// Budget range in soles; returns (min, max) or null when closed without changes.
Future<(double?, double?)?> showBudgetFilterSheet(BuildContext context, double? min, double? max) =>
    showModalBottomSheet<(double?, double?)>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _BudgetSheet(min: min, max: max),
    );

class _BudgetSheet extends StatefulWidget {
  const _BudgetSheet({this.min, this.max});

  final double? min;
  final double? max;

  @override
  State<_BudgetSheet> createState() => _BudgetSheetState();
}

class _BudgetSheetState extends State<_BudgetSheet> {
  late final _min = TextEditingController(text: widget.min?.toStringAsFixed(0));
  late final _max = TextEditingController(text: widget.max?.toStringAsFixed(0));
  String? _error;

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  void _apply() {
    final min = double.tryParse(_min.text.trim());
    final max = double.tryParse(_max.text.trim());
    if (min != null && max != null && min > max) {
      setState(() => _error = context.l10n.validationBudgetRange);
      return;
    }
    Navigator.pop(context, (min, max));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(l10n.budgetRange, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(
            child: TextField(
              controller: _min,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: l10n.minimum, prefixText: 'S/ '),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _max,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: l10n.maximum, prefixText: 'S/ ', errorText: _error),
            ),
          ),
        ]),
        const SizedBox(height: 16),
        FilledButton(onPressed: _apply, child: Text(l10n.applyFilters)),
        TextButton(onPressed: () => Navigator.pop(context, (null, null)), child: Text(l10n.clearFilters)),
      ]),
    );
  }
}
