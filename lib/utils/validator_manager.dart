import 'dart:async';

import 'package:email_validator/email_validator.dart';

class ValidatorManager {
  final validateEmail =
      StreamTransformer<String, String>.fromHandlers(handleData: (email, sink) {
    if (EmailValidator.validate(email) == true) {
      sink.add(email);
    } else {
      sink.addError("Please enter a valid email address");
    }
  });
  final validatePassword = StreamTransformer<String, String>.fromHandlers(
    handleData: (password, sink) {
      String pattern =
          r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
      RegExp regex = RegExp(pattern);
      if (regex.hasMatch(password)) {
        sink.add(password);
      } else {
        sink.addError(
            "Password must contain at least one upper case, lower case, number and special character and 8 digit long");
      }
    },
  );
}
