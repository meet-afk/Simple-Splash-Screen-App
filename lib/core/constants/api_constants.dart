class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://sowlab.com/assignment';

  // Auth endpoints
  static const String register = '$baseUrl/user/register';
  static const String login = '$baseUrl/user/login';
  static const String forgotPassword = '$baseUrl/user/forgot-password';
  static const String verifyOtp = '$baseUrl/user/verify-otp';
  static const String resetPassword = '$baseUrl/user/reset-password';

  // Timeouts
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
}
