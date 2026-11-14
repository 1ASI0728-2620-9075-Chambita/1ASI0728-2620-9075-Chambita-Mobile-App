/// Public settings, overridable at build time with --dart-define (no secrets here).
class AppConfig {
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://chambita-web-services.vercel.app/api/v1',
  );
  static const landingUrl = String.fromEnvironment(
    'LANDING_URL',
    defaultValue: 'https://chambita-landing-page.vercel.app',
  );
  static const webAppUrl = String.fromEnvironment(
    'WEB_APP_URL',
    defaultValue: 'https://chambita-web-app.vercel.app',
  );
}
