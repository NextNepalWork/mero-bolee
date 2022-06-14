import 'package:flutter/foundation.dart';

class APIBase {
  static String get baseUrl {
    if (kReleaseMode) {
      return 'https://office.merobolee.com/';
    } else {
      return "https://office.merobolee.com/";
    }
  }
}
