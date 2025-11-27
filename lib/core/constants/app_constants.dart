import '../utils/platform_utils.dart';

class AppConstants {
  static const String appName = 'Campus Lost & Found';
  static const String appTagline = 'Find What You Lost';
  
  // Storage keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  
  // Platform info
  static bool get isWeb => PlatformUtils.isWeb;
  static bool get isMobile => PlatformUtils.isMobile;
  static bool get isDesktop => PlatformUtils.isDesktop;
}

class ApiEndpoints {
  // Smart API endpoint detection
  static String get baseUrl {
    if (PlatformUtils.isWeb) {
      return 'http://localhost:8080/api';
    } else if (PlatformUtils.isAndroid) {
      return 'http://10.0.2.2:8080/api';
    } else {
      return 'http://localhost:8080/api';
    }
  }
  
  static String get login => '$baseUrl/auth/login';
  static String get register => '$baseUrl/auth/register';
  static String get googleAuth => '$baseUrl/auth/google';
  static String get validateToken => '$baseUrl/auth/validate';
  static String get forgotPassword => '$baseUrl/auth/forgot-password';
  static String get resetPassword => '$baseUrl/auth/reset-password';
  static String get verifyResetToken => '$baseUrl/auth/verify-reset-token';
}