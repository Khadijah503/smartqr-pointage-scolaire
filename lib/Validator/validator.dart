extension ExString on String {
  bool get isValidMail {
    String pattern = r'^[a-zA-Z0-9._%+-]+@ept\.sn$';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(this);
  }

  bool get isValidPassword {
    String pattern =
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(this);
  }
}
