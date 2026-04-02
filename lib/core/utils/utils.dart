class Utils {
  static String? validate(String? value, {field, String? confirmPw}) {
    value ??= "";
    if (value.isEmpty) {
      if (field == "email") {
        return 'Enter your email address';
      } else if (field == "password" || field == "confirmPassword") {
        return 'Enter your password';
      } else if (field == "name") {
        return 'Enter your full name';
      } else if (field == "desc") {
        return 'Please enter task description';
      }
    } else {
      if (field == "password") {
        if (value.length < 6) {
          return "Password must be at least 6 characters";
        }
      }
      if (field == "confirmPassword") {
        if (value.length < 6) {
          return "Password must be at least 6 characters";
        } else if (value != confirmPw) {
          return "Password does not match.";
        }
      }
      if (field == "email") {
        String emailPattern =
            r'^[a-zA-Z0-9]+([._%+-]?[a-zA-Z0-9]+)*@[a-zA-Z0-9-]+(\.[a-zA-Z]{2,})+$';
        RegExp regex = RegExp(emailPattern);
        if (!regex.hasMatch(value)) {
          return "Please enter a valid email address";
        }
      }
    }
    return null;
  }
}
