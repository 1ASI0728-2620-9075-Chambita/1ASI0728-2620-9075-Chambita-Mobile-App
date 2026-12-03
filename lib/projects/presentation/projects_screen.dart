import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/formatters.dart';
import '../../core/theme.dart';
import '../../core/widgets/common.dart';
import '../model/project.dart';
import 'budget_filter_sheet.dart';
import 'project_detail_screen.dart';

/// M05 · Search of open projects by keyword, category and budget (US18).
class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  ProjectFilters _filters = const ProjectFilters();
  Future<List<Project>>? _projects;
  Timer? _debounce;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _projects ??= _search();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<List<Project>> _search() => context.services.projects.search(_filters);

  void _apply(ProjectFilters filters) => setState(() {
        _filters = filters;
        _projects = _search();
      });

  void _onQuery(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () => _apply(_filters.copyWith(query: query)));
  }

  Future<void> _chooseCategory() async {
    final l10n = context.l10n;
    final selected = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ListTile(title: Text(l10n.allCategories), onTap: () => Navigator.pop(context, '')),
          for (final category in serviceCategories)
            ListTile(
              title: Text(categoryLabel(l10n, category)),
              trailing: _filters.category == category ? const Icon(Icons.check, color: ChambitaColors.primary) : null,
              onTap: () => Navigator.pop(context, category),
            ),
        ]),
      ),
    );
    if (selected != null) _apply(_filters.copyWith(category: () => selected.isEmpty ? null : selected));
  }

  Future<void> _chooseBudget() async {
    final range = await showBudgetFilterSheet(context, _filters.minBudget, _filters.maxBudget);
    if (range != null) _apply(_filters.copyWith(minBudget: () => range.$1, maxBudget: () => range.$2));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final user = context.services.session.user!;
    final language = context.languageCode;
    return Scaffold(
      backgroundColor: ChambitaColors.page,
      body: SafeArea(
        child: Column(children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Column(children: [
              Row(children: [
                Expanded(child: Text(l10n.tabProjects, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700))),
                InitialsAvatar(initials(user.fullName)),
              ]),
              const SizedBox(height: 12),
              TextField(
                onChanged: _onQuery,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: l10n.searchProjects,
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: ChambitaColors.grey,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(999), borderSide: BorderSide.none),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(999), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: [
                  FilterChip(
                    label: Text(_filters.category == null ? l10n.category : categoryLabel(l10n, _filters.category!)),
                    selected: _filters.category != null,
                    onSelected: (_) => _chooseCategory(),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: Text(_filters.minBudget == null && _filters.maxBudget == null
                        ? l10n.budget
                        : '${formatMoney(_filters.minBudget ?? 0, language)} – ${_filters.maxBudget == null ? '…' : formatMoney(_filters.maxBudget, language)}'),
                    selected: _filters.minBudget != null || _filters.maxBudget != null,
                    onSelected: (_) => _chooseBudget(),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: Text(_filters.sort == ProjectSort.recent ? l10n.sortRecent : l10n.sortBudget),
                    selected: false,
                    onSelected: (_) => _apply(_filters.copyWith(
                        sort: _filters.sort == ProjectSort.recent ? ProjectSort.budget : ProjectSort.recent)),
                    avatar: const Icon(Icons.swap_vert, size: 18),
                  ),
                ]),
              ),
            ]),
          ),
          Expanded(
            child: AsyncView(
              future: _projects,
              onRetry: () => _apply(_filters),
              builder: (context, projects) => RefreshIndicator(
                onRefresh: () async => _apply(_filters),
                child: projects.isEmpty
                    ? ListView(padding: const EdgeInsets.all(32), children: [
                        const Icon(Icons.search_off, size: 48, color: ChambitaColors.muted),
                        const SizedBox(height: 12),
                        Text(l10n.noProjects, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text(_filters.hasFilters ? l10n.widenFilters : l10n.noProjectsYet,
                            textAlign: TextAlign.center, style: const TextStyle(color: ChambitaColors.muted)),
                        if (_filters.hasFilters) ...[
                          const SizedBox(height: 12),
                          OutlinedButton(onPressed: () => _apply(ProjectFilters(sort: _filters.sort)), child: Text(l10n.clearFilters)),
                        ],
                      ])
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: projects.length + 1,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) => index == 0
                            ? Text(l10n.openProjects(projects.length),
                                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: ChambitaColors.muted))
                            : ProjectCard(project: projects[index - 1]),
                      ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final days = daysUntil(project.deadline);
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: ChambitaColors.line)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProjectDetailScreen(projectId: project.id))),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Pill.blue(categoryLabel(l10n, project.category)),
              const Spacer(),
              if (project.isNew()) Pill.orange(l10n.newBadge),
            ]),
            const SizedBox(height: 8),
            Text(project.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, height: 1.4)),
            const SizedBox(height: 4),
            Text(project.clientName, style: const TextStyle(fontSize: 13, color: ChambitaColors.muted)),
            const SizedBox(height: 8),
            Row(children: [
              Text(formatMoney(project.budget, context.languageCode), style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(width: 12),
              Expanded(
                child: Text('${l10n.daysCount(days)} · ${l10n.proposalsCount(project.proposalsCount)}',
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, color: ChambitaColors.muted)),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}
