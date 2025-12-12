class Validators {
  static String? validateEmpty(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters long';
    }
    if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) {
      return 'Name can only contain letters and spaces';
    }
    return null;
  }

  static String? validateClassName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Class name is required';
    }
    if (value.trim().length < 2) {
      return 'Class name must be at least 2 characters long';
    }
    return null;
  }

  static String? validateStudentName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Student name is required';
    }
    if (value.trim().length < 2) {
      return 'Student name must be at least 2 characters long';
    }
    return null;
  }
}