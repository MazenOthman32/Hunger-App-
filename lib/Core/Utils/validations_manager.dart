class ValidationsManager {
  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) return "Email is required";
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!emailRegex.hasMatch(value)) return "Enter a valid email";
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) return "Password is required";
    if (value.length < 6) return "Password must be at least 6 characters";
    return null;
  }

  static String? confirmPasswordValidator(String? value, String password) {
    if (value == null || value.isEmpty) return "Confirm your password";
    if (value != password) return "Passwords do not match";
    return null;
  }

  static String? fullNameValidator(String? value) {
    if (value == null || value.isEmpty) return "Full name is required";
    if (value.length < 3) return "Full name must be at least 3 characters";
    final nameRegex = RegExp(r"^[a-zA-Z\s]+$");
    if (!nameRegex.hasMatch(value))
      return "Full name can only contain letters and spaces";
    return null;
  }

  static String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) return "Phone number is required";
    final phoneRegex = RegExp(r"^\+?\d{10,12}$");

    if (!phoneRegex.hasMatch(value)) return "Enter a valid phone number";
    return null;
  }
}
