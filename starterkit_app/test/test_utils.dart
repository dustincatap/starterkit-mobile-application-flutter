// ignore_for_file: prefer-static-class

import 'dart:ui';

import 'package:starterkit_app/common/localization/localization.dart';

Future<Il8n> setupLocale([String langCode = 'en']) {
  return Localization.load(Locale(langCode));
}
