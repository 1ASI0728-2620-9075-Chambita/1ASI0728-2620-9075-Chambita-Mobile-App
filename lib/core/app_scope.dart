import '../assistance/data/assistant_service.dart';
import 'package:flutter/widgets.dart';

import '../certification/data/certificates_service.dart';
import '../engagements/data/engagements_service.dart';
import '../iam/data/auth_service.dart';
import '../profiles/data/profiles_service.dart';
import '../projects/data/projects_service.dart';
import 'api_client.dart';
import 'session.dart';

/// Services of each bounded context, shared with every screen.
class AppServices {
  AppServices({required this.api, required this.session, required this.language})
      : auth = AuthService(api, session),
        profiles = ProfilesService(api),
        projects = ProjectsService(api),
        engagements = EngagementsService(api),
        certificates = CertificatesService(api),
        assistant = AssistantService(api);

  final ApiClient api;
  final SessionController session;
  final LanguageController language;
  final AuthService auth;
  final ProfilesService profiles;
  final ProjectsService projects;
  final EngagementsService engagements;
  final CertificatesService certificates;
  final AssistantService assistant;
}

class AppScope extends InheritedWidget {
  const AppScope({super.key, required this.services, required super.child});

  final AppServices services;

  static AppServices of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.services;

  @override
  bool updateShouldNotify(AppScope oldWidget) => services != oldWidget.services;
}
