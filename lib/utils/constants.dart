class AppConstants {
  static const String appName = 'CertiChain';
  static const String appTagline = 'Blockchain Verified Certificates';
  static const String appVersion = '1.0.0';

  static const String splashRoute = '/';
  static const String onboardingRoute = '/onboarding';
  static const String homeRoute = '/home';
  static const String uploadRoute = '/upload';
  static const String verifyRoute = '/verify';
  static const String profileRoute = '/profile';
  static const String certificateDetailRoute = '/certificate';

  static const String isFirstLaunchKey = 'is_first_launch';
  static const String darkModeKey = 'dark_mode';

  static const int maxFileSize = 10 * 1024 * 1024;
  static const List<String> allowedFileTypes = ['pdf', 'jpg', 'jpeg', 'png'];
}
