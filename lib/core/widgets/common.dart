import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../api_client.dart';
import '../app_scope.dart';
import '../theme.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  AppServices get services => AppScope.of(this);
  String get languageCode => Localizations.localeOf(this).languageCode;
}

/// Message for a failed call: the translated API detail or a generic text.
String errorMessage(BuildContext context, Object error) {
  if (error is ApiException) {
    if (error.isNetworkError) return context.l10n.errorNetwork;
    if (error.message != null && error.message!.isNotEmpty) return error.message!;
  }
  return context.l10n.errorUnexpected;
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

String categoryLabel(AppLocalizations l10n, String code) => switch (code) {
      'GRAPHIC_DESIGN' => l10n.categoryGraphicDesign,
      'SOFTWARE_DEVELOPMENT' => l10n.categorySoftware,
      'DIGITAL_MARKETING' => l10n.categoryMarketing,
      'COPYWRITING' => l10n.categoryCopywriting,
      _ => code,
    };

/// Hexagon-and-check logo of Chambita.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.size = 32});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(dimension: size, child: CustomPaint(painter: _LogoPainter()));
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 120;
    canvas.scale(scale);
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(0, 0, 120, 120), const Radius.circular(28)),
        Paint()..color = ChambitaColors.brand);
    final stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final hexagon = Path();
    for (var i = 0; i < 6; i++) {
      final angle = -math.pi / 2 + i * math.pi / 3;
      final point = Offset(60 + 36 * math.cos(angle), 60 + 36 * math.sin(angle));
      i == 0 ? hexagon.moveTo(point.dx, point.dy) : hexagon.lineTo(point.dx, point.dy);
    }
    canvas.drawPath(hexagon..close(), stroke..strokeWidth = 8);
    canvas.drawPath(
        Path()
          ..moveTo(44, 61)
          ..lineTo(55.5, 72.5)
          ..lineTo(77, 50),
        stroke..strokeWidth = 9);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Coloured rounded label (status, category, badges).
class Pill extends StatelessWidget {
  const Pill(this.label, {super.key, this.background = ChambitaColors.grey, this.foreground = ChambitaColors.ink, this.icon});

  factory Pill.orange(String label, {IconData? icon}) =>
      Pill(label, background: ChambitaColors.orangeChip, foreground: ChambitaColors.orangeInk, icon: icon);
  factory Pill.blue(String label) => Pill(label, background: ChambitaColors.blueSoft, foreground: ChambitaColors.blueInk);
  factory Pill.green(String label, {IconData? icon}) =>
      Pill(label, background: ChambitaColors.greenSoft, foreground: ChambitaColors.greenInk, icon: icon);
  factory Pill.red(String label) => Pill(label, background: ChambitaColors.redBg, foreground: ChambitaColors.red);

  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(999)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[Icon(icon, size: 14, color: foreground), const SizedBox(width: 4)],
          Flexible(child: Text(label, style: TextStyle(color: foreground, fontSize: 12, fontWeight: FontWeight.w700))),
        ]),
      );
}

/// Pill for the status of an engagement, proposal, project or certificate.
Pill statusPill(AppLocalizations l10n, String status) => switch (status) {
      'PENDING' => Pill.orange(l10n.statusWaiting),
      'ACCEPTED' => Pill.green(l10n.statusAccepted),
      'DECLINED' || 'CLOSED' => Pill(l10n.statusNotChosen),
      'PENDING_PAYMENT' => Pill.orange(l10n.statusPendingPayment),
      'ACTIVE' => Pill.blue(l10n.statusActive),
      'IN_REVIEW' => Pill.blue(l10n.statusInReview),
      'COMPLETED' => Pill.green(l10n.statusCompleted),
      'CANCELLED' => Pill.red(l10n.statusCancelled),
      'ISSUED' => Pill.green(l10n.statusIssued),
      'FAILED' => Pill.red(l10n.statusFailed),
      'REVOKED' => Pill.red(l10n.statusRevoked),
      _ => Pill.orange(l10n.statusInProcess),
    };

/// Pill for a certificate: PENDING means it is being registered on the blockchain.
Pill certificatePill(AppLocalizations l10n, String status) =>
    status == 'PENDING' ? Pill.orange(l10n.statusInProcess) : statusPill(l10n, status);

/// Tinted box with an icon for notices (protected payment, deadlines, privacy).
class NoticeBox extends StatelessWidget {
  const NoticeBox({super.key, required this.text, this.icon = Icons.lock_outline, this.tone = NoticeTone.blue});

  final String text;
  final IconData icon;
  final NoticeTone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (tone) {
      NoticeTone.blue => (ChambitaColors.blueBg, ChambitaColors.blueInk),
      NoticeTone.green => (ChambitaColors.greenSoft, ChambitaColors.greenInk),
      NoticeTone.orange => (ChambitaColors.orangeSoft, ChambitaColors.orangeInk),
      NoticeTone.red => (ChambitaColors.redBg, ChambitaColors.red),
    };
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(12)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 22, color: foreground),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: TextStyle(color: foreground, fontSize: 14, height: 1.4))),
      ]),
    );
  }
}

enum NoticeTone { blue, green, orange, red }

/// "Paso 1 de 3" with the progress bars of the registration (M02–M04).
class SignUpSteps extends StatelessWidget {
  const SignUpSteps({super.key, required this.current});

  final int current;

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(context.l10n.signUpStep(current),
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: ChambitaColors.muted)),
        const SizedBox(height: 8),
        Row(children: [
          for (var step = 1; step <= 3; step++) ...[
            Expanded(
              child: Container(
                height: 6,
                decoration: BoxDecoration(
                  color: step <= current ? ChambitaColors.primary : ChambitaColors.line,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            if (step < 3) const SizedBox(width: 6),
          ],
        ]),
      ]);
}

/// Paid · In progress · In review · Completed (M10).
class EngagementSteps extends StatelessWidget {
  const EngagementSteps({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = [l10n.stepPaid, l10n.stepInProgress, l10n.stepInReview, l10n.stepCompleted];
    return Semantics(
      label: l10n.engagementProgress,
      child: Row(children: [
        for (var index = 0; index < 4; index++) ...[
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                height: 6,
                decoration: BoxDecoration(
                  color: step == 4 || index < step
                      ? ChambitaColors.green
                      : index == step
                          ? ChambitaColors.primary
                          : ChambitaColors.line,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 6),
              Text(labels[index],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: index == step && step != 4 ? ChambitaColors.primary : ChambitaColors.muted,
                  )),
            ]),
          ),
          if (index < 3) const SizedBox(width: 6),
        ],
      ]),
    );
  }
}

class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar(this.text, {super.key, this.size = 40, this.blue = false});

  final String text;
  final double size;
  final bool blue;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: blue ? ChambitaColors.blueSoft : ChambitaColors.orangeChip,
            shape: BoxShape.circle,
          ),
          child: Text(text,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: size * 0.35,
                color: blue ? ChambitaColors.blueInk : ChambitaColors.orangeInk,
              )),
        ),
      );
}

/// ES / EN switch shared by the welcome and profile screens.
class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final language = context.services.language;
    return Semantics(
      label: context.l10n.language,
      child: SegmentedButton<String>(
        showSelectedIcon: false,
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: ChambitaColors.ink,
          selectedForegroundColor: Colors.white,
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
        ),
        segments: const [ButtonSegment(value: 'es', label: Text('ES')), ButtonSegment(value: 'en', label: Text('EN'))],
        selected: {language.locale.languageCode},
        onSelectionChanged: (selection) => language.change(selection.first),
      ),
    );
  }
}

/// Loading, error with retry, or the content.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({super.key, required this.future, required this.builder, required this.onRetry});

  final Future<T>? future;
  final Widget Function(BuildContext context, T data) builder;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => FutureBuilder<T>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(errorMessage(context, snapshot.error!), textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  OutlinedButton(onPressed: onRetry, child: Text(context.l10n.retry)),
                ]),
              ),
            );
          }
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          return builder(context, snapshot.data as T);
        },
      );
}
