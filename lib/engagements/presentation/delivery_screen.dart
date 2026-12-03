import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../core/api_client.dart';
import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../model/engagement.dart';

/// M12 · Deliver the final work with a file or a link (US25).
class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({super.key, required this.engagement, required this.clientFirstName});

  final Engagement engagement;
  final String clientFirstName;

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  final _link = TextEditingController();
  final _note = TextEditingController();
  String? _fileName;
  String? _fileUrl;
  bool _uploading = false;
  bool _sending = false;
  bool _showLink = false;
  String? _error;

  @override
  void dispose() {
    _link.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final file = await FilePicker.pickFile();
    if (file == null || !mounted) return;
    setState(() {
      _uploading = true;
      _error = null;
    });
    try {
      final url = await context.services.engagements.uploadFile(file.name, await file.readAsBytes());
      setState(() {
        _fileName = file.name;
        _fileUrl = url;
      });
    } on ApiException catch (error) {
      if (mounted) setState(() => _error = errorMessage(context, error));
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    final link = _link.text.trim();
    // US25 · Escenario 2: an empty delivery is rejected before calling the API.
    if (_fileUrl == null && link.isEmpty) {
      setState(() => _error = l10n.deliveryEmpty);
      return;
    }
    if (link.isNotEmpty && Uri.tryParse(link)?.hasScheme != true) {
      setState(() => _error = l10n.validationLink);
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await context.services.engagements.deliver(
        widget.engagement.id,
        fileUrl: _fileUrl,
        linkUrl: link.isEmpty ? null : link,
        note: _note.text.trim().isEmpty ? null : _note.text.trim(),
      );
      if (!mounted) return;
      showMessage(context, l10n.deliverySent(widget.clientFirstName));
      Navigator.of(context).pop(true);
    } on ApiException catch (error) {
      if (mounted) setState(() => _error = errorMessage(context, error));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.close), tooltip: l10n.close, onPressed: () => Navigator.pop(context)),
        title: Text(l10n.deliverWork),
        shape: const Border(bottom: BorderSide(color: ChambitaColors.line)),
      ),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.all(20), children: [
          Text(l10n.deliveryIntro(widget.clientFirstName), style: const TextStyle(fontSize: 15, color: ChambitaColors.muted, height: 1.4)),
          const SizedBox(height: 20),
          Text(l10n.files, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          if (_fileName != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: ChambitaColors.line)),
              child: Row(children: [
                const Icon(Icons.insert_drive_file_outlined, color: ChambitaColors.primary),
                const SizedBox(width: 12),
                Expanded(child: Text(_fileName!, style: const TextStyle(fontWeight: FontWeight.w700))),
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: l10n.removeFile,
                  onPressed: () => setState(() {
                    _fileName = null;
                    _fileUrl = null;
                  }),
                ),
              ]),
            ),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _uploading ? null : _pickFile,
                icon: _uploading
                    ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.upload_outlined),
                label: Text(_uploading ? l10n.uploading : l10n.uploadFile),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => setState(() => _showLink = true),
                icon: const Icon(Icons.link),
                label: Text(l10n.pasteLink),
              ),
            ),
          ]),
          if (_showLink) ...[
            const SizedBox(height: 12),
            TextField(
              key: const Key('delivery-link'),
              controller: _link,
              keyboardType: TextInputType.url,
              autofocus: true,
              decoration: InputDecoration(labelText: l10n.deliveryLink, hintText: 'https://'),
            ),
          ],
          const SizedBox(height: 16),
          TextField(
            controller: _note,
            maxLines: 5,
            maxLength: 600,
            decoration: InputDecoration(labelText: l10n.commentFor(widget.clientFirstName), alignLabelWithHint: true),
          ),
          NoticeBox(
            text: l10n.releaseOnApproval(formatMoney(widget.engagement.agreedPrice, context.languageCode)),
            icon: Icons.lock_outline,
            tone: NoticeTone.green,
          ),
          if (_error != null) ...[const SizedBox(height: 12), NoticeBox(text: _error!, icon: Icons.error_outline, tone: NoticeTone.red)],
          const SizedBox(height: 24),
          FilledButton(onPressed: _sending || _uploading ? null : _send, child: Text(_sending ? l10n.wait : l10n.sendDelivery)),
        ]),
      ),
    );
  }
}
