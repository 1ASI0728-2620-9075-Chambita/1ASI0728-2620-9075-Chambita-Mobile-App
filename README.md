# Chambita · Mobile App

Mobile application of **Chambita** for university students: they sign up with their institutional email, complete
their profile, search projects, send proposals, deliver the work through a protected payment and receive experience
certificates registered on Ethereum Sepolia (UPC · 1ASI0728 Arquitecturas de Software Emergentes).

## Screens and user stories (Sprint 1)

| Screen | Content | User stories |
|--------|---------|--------------|
| M01 | Welcome and language switch | — |
| M02 | Sign-up with the institutional email (step 1 of 3) | US09 |
| M03 | Six-digit verification code (step 2 of 3) | US09 |
| — | Sign in | US11 |
| M04 | Complete or edit the professional profile and portfolio (step 3 of 3) | US13, US14 |
| M05 | Project search by keyword, category and budget, sorted by most recent or highest budget | US18 |
| M06 | Project detail | US18 |
| M07, M08 | Send a proposal and confirmation | US19 |
| M09 | My work: engagements in progress, proposals and finished work | — |
| M10 | Engagement status and protected payment | US25 |
| M12 | Deliver the work with a file or a link | US25 |
| M15 | Profile with the experience certificates and their status | US33 |

Notifications, messages, progress reports, earnings, certificate sharing and the AI proposal coach belong to Sprint 2.

## Architecture

Flutter (Material 3) organized by bounded context, like the RESTful API:

```
lib/
  core/            API client, session (secure storage), language, theme, shared widgets
  iam/             sign-up, verification code, sign-in
  profiles/        professional profile and portfolio
  projects/        search, detail and proposals
  engagements/     engagements, protected payment and deliveries
  certification/   certificates of the student
  home/            bottom navigation
  l10n/            texts in es_419 (app_es.arb) and en_US (app_en.arb)
```

The JWT is kept with `flutter_secure_storage`; every request sends `Authorization` and `Accept-Language`, and an
expired session returns to the welcome screen.

## Configuration

Public URLs are set at build time with `--dart-define` (see `lib/core/config.dart`):

| Variable | Default |
|----------|---------|
| `API_BASE_URL` | `https://chambita-web-services.vercel.app/api/v1` |
| `LANDING_URL` | `https://chambita-landing-page.vercel.app` |

To use a local API from the Android emulator: `--dart-define=API_BASE_URL=http://10.0.2.2:8080/api/v1`
(debug builds allow HTTP). The API can run locally with `./mvnw spring-boot:test-run` in the Web Services repository.

## Run, test and build

```bash
flutter pub get
flutter run
flutter test                 # unit and widget tests
flutter build apk --release  # build/app/outputs/flutter-apk/app-release.apk
```

Tested with Flutter 3.47 (Dart 3.13). `google_fonts` stays on 6.x because 9.x depends on the new `material_ui`
package, which is not compatible with this Flutter version.

## Tests

`flutter_test` covers the API client (headers, query, problem details, expired session, network errors), formatters
and models, and the screens of sign-up, verification code, sign-in, project search, proposal, delivery, engagement,
profile completion and certificates, against a fake API.

## Distribution

The release APK is shared through Google Drive and linked from the landing page.

## Conventions

GitFlow (`main`, `develop`, `feature/*`, `release/*`, `hotfix/*`), Semantic Versioning, Conventional Commits and
Effective Dart. Code in English; texts in es_419 and en_US.
