import 'package:flutter/widgets.dart';
import 'package:starterkit_app/common/localization/generated/l10n.dart';

export 'package:starterkit_app/common/localization/generated/l10n.dart';

/// Provides access to the [Il8n] strings of the active locale without a [BuildContext],
/// for use in view models and services.
///
/// Widgets should prefer `context.il8n` (or `Il8n.of(context)`).
abstract final class Localization {
  static Il8n? _current;

  /// The [Il8n] instance of the most recently loaded locale.
  static Il8n get current {
    final Il8n? current = _current;

    if (current == null) {
      throw StateError('No Il8n instance was loaded, did you forget to call Localization.load()?');
    }

    return current;
  }

  /// Use this instead of [Il8n.delegate] so [current] follows the locale loaded by the app.
  static const LocalizationsDelegate<Il8n> delegate = _TrackingIl8nDelegate();

  /// Loads the [Il8n] instance for [locale] and makes it the [current] one.
  static Future<Il8n> load(Locale locale) async {
    final Il8n il8n = await Il8n.delegate.load(locale);
    _current = il8n;

    return il8n;
  }
}

class _TrackingIl8nDelegate extends LocalizationsDelegate<Il8n> {
  const _TrackingIl8nDelegate();

  @override
  bool isSupported(Locale locale) => Il8n.delegate.isSupported(locale);

  @override
  Future<Il8n> load(Locale locale) => Localization.load(locale);

  @override
  bool shouldReload(LocalizationsDelegate<Il8n> old) => false;
}
