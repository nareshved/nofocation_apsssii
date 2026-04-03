class OTPExtractorService {
  static final RegExp _otpRegex = RegExp(r'\b\d{4,6}\b');
  static final List<String> _otpKeywords = [
    'otp',
    'verification code',
    'verify',
    'security code',
    'auth code',
    'one time password',
    'passcode',
    'pin',
  ];

  /// Extract OTP from a given text
  static String? extractOTP(String text) {
    final lowerText = text.toLowerCase();

    // Check if text contains OTP-related keywords
    final containsKeyword = _otpKeywords.any((keyword) =>
      lowerText.contains(keyword)
    );

    if (!containsKeyword) {
      return null;
    }

    // Find all 4-6 digit numbers
    final matches = _otpRegex.allMatches(text);
    if (matches.isNotEmpty) {
      return matches.first.group(0);
    }

    return null;
  }

  /// Check if text likely contains an OTP
  static bool likelyContainsOTP(String text) {
    return extractOTP(text) != null;
  }

  /// Extract OTP and return a formatted result
  static Map<String, String?> extractOTPWithContext(String title, String message) {
    final combinedText = '$title $message';
    final otp = extractOTP(combinedText);

    return {
      'otp': otp,
      'hasOTP': otp != null ? 'true' : 'false',
    };
  }
}
