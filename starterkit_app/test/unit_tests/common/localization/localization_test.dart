import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:starterkit_app/common/localization/localization.dart';

void main() {
  group(Localization, () {
    // Must run first: `Localization` holds static state that the other tests populate.
    group('current', () {
      test('should throw StateError when no locale was loaded', () {
        expect(() => Localization.current, throwsStateError);
      });
    });

    group('load', () {
      test('should return Il8n for the locale and set it as current', () async {
        const Locale expectedLocale = Locale('en');

        final Il8n actualIl8n = await Localization.load(expectedLocale);

        expect(actualIl8n.localeName, equals(expectedLocale.languageCode));
        expect(Localization.current, same(actualIl8n));
      });
    });

    group('delegate', () {
      test('should support the same locales as Il8n', () {
        for (final Locale locale in Il8n.supportedLocales) {
          expect(Localization.delegate.isSupported(locale), isTrue);
        }

        expect(Localization.delegate.isSupported(const Locale('xx')), isFalse);
      });

      test('should set current when the app loads a locale', () async {
        final Il8n actualIl8n = await Localization.delegate.load(const Locale('en'));

        expect(Localization.current, same(actualIl8n));
      });

      test('should not reload', () {
        expect(Localization.delegate.shouldReload(Localization.delegate), isFalse);
      });
    });
  });
}
