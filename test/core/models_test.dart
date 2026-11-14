import 'package:chambita_mobile/core/formatters.dart';
import 'package:chambita_mobile/engagements/model/engagement.dart';
import 'package:chambita_mobile/projects/model/project.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers.dart';

void main() {
  test('formats soles, initials and days until the deadline', () {
    expect(formatMoney(450, 'es'), 'S/ 450.00');
    expect(formatMoney(1250.5, 'en'), 'S/ 1,250.50');
    expect(initials('Valeria Rojas Quispe'), 'VR');
    expect(daysUntil('2026-11-24', today: DateTime(2026, 11, 14, 22)), 10);
  });

  test('sorts projects by most recent or highest budget (US18)', () {
    final projects = [
      Project.fromJson(projectJson(id: 'a', budget: 300, createdAt: '2026-11-10T10:00:00Z')),
      Project.fromJson(projectJson(id: 'b', budget: 600, createdAt: '2026-11-12T10:00:00Z')),
      Project.fromJson(projectJson(id: 'c', budget: 450, createdAt: '2026-11-14T10:00:00Z')),
    ];
    expect(sortProjects(projects, ProjectSort.recent).map((project) => project.id), ['c', 'b', 'a']);
    expect(sortProjects(projects, ProjectSort.budget).map((project) => project.id), ['b', 'c', 'a']);
  });

  test('marks projects published in the last 48 hours as new', () {
    final project = Project.fromJson(projectJson(createdAt: '2026-11-14T10:00:00Z'));
    expect(project.isNew(now: DateTime.parse('2026-11-15T10:00:00Z')), isTrue);
    expect(project.isNew(now: DateTime.parse('2026-11-17T10:00:00Z')), isFalse);
  });

  test('only active engagements accept a delivery (US25)', () {
    expect(Engagement.fromJson(engagementJson(status: 'ACTIVE')).canDeliver, isTrue);
    expect(Engagement.fromJson(engagementJson(status: 'PENDING_PAYMENT')).canDeliver, isFalse);
    expect(Engagement.fromJson(engagementJson(status: 'IN_REVIEW')).step, 2);
    expect(Engagement.fromJson(engagementJson(status: 'COMPLETED')).isFinished, isTrue);
  });
}
