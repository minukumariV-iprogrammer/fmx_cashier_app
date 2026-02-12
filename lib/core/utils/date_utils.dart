class LocalDateUtils {
  /// Validates that the user is at least 18 years old using a robust method
  /// that compares individual date components to avoid leap year issues.
  ///
  /// Returns an error message string if validation fails, otherwise returns null.

  static String? validateAge({required DateTime? dateOfBirth}) {
    // No validation is needed if the date of birth is not provided.
    if (dateOfBirth == null) {
      return null;
    }

    final now = DateTime.now();

    // 1. Check the difference in years
    final yearDiff = now.year - dateOfBirth.year;

    // 2. If the year difference is more than 18, they are old enough.
    if (yearDiff > 18) {
      return null;
    }

    // 3. If the year difference is less than 18, they are too young.
    if (yearDiff < 18) {
      return 'You must be at least 18 years old.';
    }

    // 4. If the year difference is exactly 18, we must check month and day.
    // If the current month is before their birth month, they aren't 18 yet.
    if (now.month < dateOfBirth.month) {
      return 'You must be at least 18 years old.';
    }

    // If the current month is after their birth month, they are 18.
    if (now.month > dateOfBirth.month) {
      return null;
    }

    // 5. If months are the same, we must check the day.
    // If the current day is before their birth day, they aren't 18 yet.
    if (now.day < dateOfBirth.day) {
      return 'You must be at least 18 years old.';
    }

    // If we've reached here, the user is exactly 18 or older.
    return null;
  }

  static DateTime convertUtcToLocal(DateTime utcDateTime) => utcDateTime.toLocal();

  /// Validates that the anniversary date is after the date of birth.
  ///
  /// Returns an error message string if validation fails, otherwise returns null.
  static String? validateAnniversary({
    required DateTime? dateOfAnniversary,
    required DateTime? dateOfBirth,
  }) {
    // Validation can only occur if both dates are present.
    if (dateOfAnniversary == null || dateOfBirth == null) {
      return null;
    }

    // The anniversary must be chronologically after the date of birth.
    // The condition `!isAfter` correctly checks if the anniversary is
    // before or on the same day as the date of birth.
    if (!dateOfAnniversary.isAfter(dateOfBirth)) {
      return 'Anniversary must be after the date of birth.';
    }

    // If the check passes, return null indicating no error.
    return null;
  }
}