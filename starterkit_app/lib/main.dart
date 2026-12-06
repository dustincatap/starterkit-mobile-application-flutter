// coverage:ignore-file

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:starterkit_app/common/localization/localization.dart';
import 'package:starterkit_app/core/infrastructure/logging/logger.dart';
import 'package:starterkit_app/core/service_locator.dart';
import 'package:starterkit_app/core/service_registrar.dart';
import 'package:starterkit_app/features/app/presentation/views/app.dart';

Future<void> main() async {
  ServiceRegistrar.registerDependencies();

  final Logger zoneLogger = ServiceLocator.get<Logger>();
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await Localization.load(const Locale('en'));
      runApp(const App());
    },
    (Object ex, StackTrace st) => zoneLogger.log(LogLevel.error, 'Unhandled error', ex, st),
  );
}
