/// Layout, animation, and spacing constants used across the app.
abstract final class AppConstants {
  static const double radiusXs = 8;
  static const double radiusSm = 12;
  static const double radiusMd = 16;
  static const double radiusLg = 20;
  static const double radiusXl = 28;

  static const double spacingXs = 4;
  static const double spacingSm = 8;
  static const double spacingMd = 12;
  static const double spacingLg = 16;
  static const double spacingXl = 24;
  static const double spacingXxl = 32;

  static const double elevationSm = 4;
  static const double elevationMd = 8;
  static const double elevationLg = 16;

  static const Duration animFast = Duration(milliseconds: 200);
  static const Duration animNormal = Duration(milliseconds: 350);
  static const Duration animSlow = Duration(milliseconds: 600);
  static const Duration bannerInterval = Duration(seconds: 4);
  static const Duration staggerDelay = Duration(milliseconds: 80);

  static const int mobileGridColumns = 2;
  static const int tabletGridColumns = 3;
  static const int desktopGridColumns = 4;
  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 900;

  static const String fashionStoreName = 'LuxeLane';
  static const String groceryStoreName = 'SwiftMart';
  static const String defaultUserName = 'Alex';
  static const String defaultLocation = 'Koramangala, Bengaluru';
  static const String deliveryEta = '12 min';
}
