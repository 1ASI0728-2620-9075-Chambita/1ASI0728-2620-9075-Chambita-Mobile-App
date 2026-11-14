import 'package:flutter/material.dart';

import '../../core/api_client.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../../home/home_shell.dart';
import '../../projects/model/project.dart';
import '../model/student_profile.dart';
import 'portfolio_sheet.dart';

/// M04 · Complete (or edit) the professional profile (US13).
class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key, required this.profile, this.onboarding = false});

  final StudentProfile profile;

  /// Step 3 of 3 of the registration; otherwise "Edit profile".
  final bool onboarding;

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _form = GlobalKey<FormState>();
  late final _career = TextEditingController(text: widget.profile.career);
  late final _cycle = TextEditingController(text: widget.profile.cycle?.toString());
  late final _bio = TextEditingController(text: widget.profile.bio);
  final _skill = TextEditingController();
  late final List<String> _skills = [...widget.profile.skills];
  late final Set<String> _categories = {...widget.profile.serviceCategories};
  late List<PortfolioItem> _portfolio = widget.profile.portfolio;
  bool _submitted = false;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _career.dispose();
    _cycle.dispose();
    _bio.dispose();
    _skill.dispose();
    super.dispose();
  }

  void _addSkill() {
    final value = _skill.text.trim();
    if (value.isNotEmpty && _skills.length < 20 && !_skills.any((skill) => skill.toLowerCase() == value.toLowerCase())) {
      setState(() => _skills.add(value));
    }
    _skill.clear();
  }

  Future<void> _save() async {
    setState(() => _submitted = true);
    if (!_form.currentState!.validate() || _categories.isEmpty || _skills.isEmpty) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    final services = context.services;
    final navigator = Navigator.of(context);
    try {
      final profile = await services.profiles.updateProfile(
        services.session.user!.id,
        career: _career.text.trim(),
        cycle: int.parse(_cycle.text.trim()),
        bio: _bio.text.trim().isEmpty ? null : _bio.text.trim(),
        skills: _skills,
        serviceCategories: _categories.toList(),
      );
      if (widget.onboarding) {
        navigator.pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const HomeShell()), (_) => false);
      } else {
        navigator.pop(profile);
      }
    } on ApiException catch (error) {
      if (mounted) setState(() => _error = errorMessage(context, error));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _managePortfolio() async {
    final items = await showPortfolioSheet(context, _portfolio);
    if (items != null) setState(() => _portfolio = items);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(widget.onboarding ? l10n.completeProfileTitle : l10n.editProfile)),
      body: SafeArea(
        child: Form(
          key: _form,
          autovalidateMode: _submitted ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
          child: ListView(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24), children: [
            if (widget.onboarding) ...[const SignUpSteps(current: 3), const SizedBox(height: 18)],
            Align(alignment: Alignment.centerLeft, child: Pill.green(l10n.verifiedStudent, icon: Icons.check)),
            const SizedBox(height: 18),
            if (_error != null) ...[NoticeBox(text: _error!, icon: Icons.error_outline, tone: NoticeTone.red), const SizedBox(height: 16)],
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: _career,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(labelText: l10n.career),
                  validator: (value) => (value ?? '').trim().isEmpty ? l10n.validationRequired : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: _cycle,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: l10n.cycle),
                  validator: (value) {
                    final cycle = int.tryParse((value ?? '').trim());
                    return cycle == null || cycle < 1 || cycle > 14 ? l10n.validationCycle : null;
                  },
                ),
              ),
            ]),
            const SizedBox(height: 20),
            Text(l10n.skills, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final skill in _skills)
                InputChip(label: Text(skill), onDeleted: () => setState(() => _skills.remove(skill)), deleteButtonTooltipMessage: l10n.remove),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(
                child: TextField(
                  controller: _skill,
                  decoration: InputDecoration(hintText: l10n.skillHint, isDense: true),
                  onSubmitted: (_) => _addSkill(),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(onPressed: _addSkill, child: Text('+ ${l10n.add}')),
            ]),
            if (_submitted && _skills.isEmpty)
              Padding(padding: const EdgeInsets.only(top: 6), child: Text(l10n.validationSkills, style: const TextStyle(color: ChambitaColors.red, fontSize: 13))),
            const SizedBox(height: 20),
            Text(l10n.serviceCategories, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(l10n.serviceCategoriesHint, style: const TextStyle(fontSize: 13, color: ChambitaColors.muted)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final category in serviceCategories)
                FilterChip(
                  label: Text(categoryLabel(l10n, category)),
                  selected: _categories.contains(category),
                  onSelected: (selected) => setState(() => selected ? _categories.add(category) : _categories.remove(category)),
                ),
            ]),
            if (_submitted && _categories.isEmpty)
              Padding(padding: const EdgeInsets.only(top: 6), child: Text(l10n.validationCategories, style: const TextStyle(color: ChambitaColors.red, fontSize: 13))),
            const SizedBox(height: 20),
            TextFormField(
              controller: _bio,
              maxLines: 3,
              maxLength: 600,
              decoration: InputDecoration(labelText: l10n.bioOptional),
            ),
            const SizedBox(height: 8),
            Text.rich(TextSpan(text: l10n.portfolio, children: [
              TextSpan(text: ' ${l10n.optional}', style: const TextStyle(fontWeight: FontWeight.w400, color: ChambitaColors.muted)),
            ]), style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _managePortfolio,
              icon: const Icon(Icons.add),
              label: Text(_portfolio.isEmpty ? l10n.addWork : l10n.portfolioCount(_portfolio.length)),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                foregroundColor: ChambitaColors.muted,
                side: const BorderSide(color: ChambitaColors.inputLine),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? l10n.wait : widget.onboarding ? l10n.saveAndSeeProjects : l10n.save),
            ),
          ]),
        ),
      ),
    );
  }
}
