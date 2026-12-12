/// Pure UI input validation helpers matching the website auth rules.
class InputValidators {
  InputValidators._();

  static final RegExp _ethiopianPhoneRegex = RegExp(r'^(\+251|0)[79]\d{8}$');
  static final RegExp _emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final RegExp _tinRegex = RegExp(r'^\d{10}$');

  static String normalizeEthiopianPhone(String rawBody, {String prefix = '+251'}) {
    final clean = rawBody.trim().replaceAll(RegExp(r'\s+'), '');
    if (clean.isEmpty) return '';
    if (clean.startsWith('+251') || clean.startsWith('0')) return clean;
    return '$prefix$clean';
  }

  static bool isValidEthiopianPhone(String fullPhone) {
    return _ethiopianPhoneRegex.hasMatch(fullPhone);
  }

  static bool isValidEmail(String email) {
    return _emailRegex.hasMatch(email.trim());
  }

  static bool isValidTin(String tin) {
    return _tinRegex.hasMatch(tin.trim());
  }

  static int passwordStrengthScore(String password) {
    if (password.isEmpty) return 0;
    int score = 0;
    if (password.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(password)) score++;
    if (RegExp(r'[0-9]').hasMatch(password)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(password)) score++;
    return score;
  }
}
