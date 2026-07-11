
class LoginController {
   static String? emailOrMobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter email or mobile number';
    }

    final input = value.trim();

    final emailRegex = RegExp(
      r'^[\w\.-]+@[\w-]+\.[a-zA-Z]{2,}$',
    );

    final mobileRegex = RegExp(r'^[6-9]\d{9}$');

    if (!emailRegex.hasMatch(input) && !mobileRegex.hasMatch(input)) {
      return 'Enter a valid email or mobile number';
    }

    if (input != 'test45@yopmail.com') {
      return 'Invalid email';
    }

    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter password';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    if (value != 'Test@123') {
      return 'Invalid password';
    }

    return null;
  }
}