import 'package:flutter/material.dart';

import '../../core/widgets/common.dart';
import '../../home/home_shell.dart';
import '../../profiles/presentation/complete_profile_screen.dart';
import '../model/authenticated_user.dart';
import 'verify_code_screen.dart';

/// Where a signed-in student goes next: verify the email, complete the profile, or the projects (US09, US13).
Future<void> continueAfterSignIn(NavigatorState navigator, BuildContext context, AuthenticatedUser user) async {
  if (!user.studentVerified) {
    await navigator.push(MaterialPageRoute(builder: (_) => VerifyCodeScreen(email: user.email, sendCodeFirst: true)));
    return;
  }
  final profile = await context.services.profiles.waitForStudent(user.id);
  navigator.pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => profile.complete ? const HomeShell() : CompleteProfileScreen(profile: profile, onboarding: true)),
    (_) => false,
  );
}
