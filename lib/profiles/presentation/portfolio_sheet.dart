import 'package:flutter/material.dart';

import '../../core/api_client.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../model/student_profile.dart';

/// Add and delete portfolio works (US14). Returns the updated list.
Future<List<PortfolioItem>?> showPortfolioSheet(BuildContext context, List<PortfolioItem> items) =>
    showModalBottomSheet<List<PortfolioItem>>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _PortfolioSheet(initial: items),
    );

class _PortfolioSheet extends StatefulWidget {
  const _PortfolioSheet({required this.initial});

  final List<PortfolioItem> initial;

  @override
  State<_PortfolioSheet> createState() => _PortfolioSheetState();
}

class _PortfolioSheetState extends State<_PortfolioSheet> {
  late final List<PortfolioItem> _items = [...widget.initial];
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _link = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _link.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final services = context.services;
    try {
      final item = await services.profiles.addPortfolioItem(
        services.session.user!.id,
        title: _title.text.trim(),
        description: _description.text.trim().isEmpty ? null : _description.text.trim(),
        externalUrl: _link.text.trim().isEmpty ? null : _link.text.trim(),
      );
      setState(() => _items.add(item));
      _title.clear();
      _description.clear();
      _link.clear();
    } on ApiException catch (error) {
      if (mounted) showMessage(context, errorMessage(context, error));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete(PortfolioItem item) async {
    final services = context.services;
    try {
      await services.profiles.deletePortfolioItem(services.session.user!.id, item.id);
      setState(() => _items.remove(item));
    } on ApiException catch (error) {
      if (mounted) showMessage(context, errorMessage(context, error));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) Navigator.of(context).pop(_items);
      },
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
        child: Form(
          key: _form,
          child: ListView(shrinkWrap: true, children: [
            Text(l10n.portfolio, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            for (final item in _items)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.image_outlined, color: ChambitaColors.muted),
                title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: item.externalUrl != null ? Text(item.externalUrl!, maxLines: 1, overflow: TextOverflow.ellipsis) : null,
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: l10n.removeWork(item.title),
                  onPressed: () => _delete(item),
                ),
              ),
            if (_items.isEmpty) Text(l10n.noPortfolio, style: const TextStyle(color: ChambitaColors.muted)),
            const Divider(height: 32),
            Text(l10n.addWork, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            TextFormField(
              controller: _title,
              decoration: InputDecoration(labelText: l10n.workTitle),
              validator: (value) => (value ?? '').trim().isEmpty ? l10n.validationRequired : null,
            ),
            const SizedBox(height: 12),
            TextFormField(controller: _description, decoration: InputDecoration(labelText: l10n.workDescription)),
            const SizedBox(height: 12),
            TextFormField(
              controller: _link,
              keyboardType: TextInputType.url,
              decoration: InputDecoration(labelText: l10n.workLink, hintText: 'https://'),
              validator: (value) {
                final text = (value ?? '').trim();
                return text.isEmpty || Uri.tryParse(text)?.hasScheme == true ? null : l10n.validationLink;
              },
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _saving ? null : _add, child: Text(_saving ? l10n.wait : l10n.addWork)),
            const SizedBox(height: 8),
            TextButton(onPressed: () => Navigator.of(context).pop(_items), child: Text(l10n.done)),
          ]),
        ),
      ),
    );
  }
}
