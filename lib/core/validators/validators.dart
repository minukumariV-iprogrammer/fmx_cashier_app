class Validators {
  // Validates an Indian phone number.
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return '';
    }
    // Check if the phone number is exactly 10 digits long.
    if (value.length != 10) {
      return '';
    }
    // Check if the phone number consists only of digits.
    if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
      // This regex also checks for 10 digits, so the length check above is somewhat redundant
      // but good for a clearer error message.
      return '';
    }
    // Check if the phone number starts with 6, 7, 8, or 9.
    if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(value)) {
      return 'Mobile number must start with a digit between 6 and 9';
    }
    return null;
  }

  static bool isValidEmail(String email) {
    final trimmedEmail = email.trim();
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegExp.hasMatch(trimmedEmail);
  }


  static bool isValidAadhaar(String aadhaar) {
    final aadhaarRegex = RegExp(r'^[2-9]{1}[0-9]{11}$');
    return aadhaarRegex.hasMatch(aadhaar);
  }
}