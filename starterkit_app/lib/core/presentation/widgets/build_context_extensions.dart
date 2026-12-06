// coverage:ignore-file

import 'package:material_ui/material_ui.dart';
import 'package:starterkit_app/common/localization/generated/l10n.dart';

extension BuildContextExtension on BuildContext {
  Il8n get il8n => Il8n.of(this);

  ThemeData get theme => Theme.of(this);
}
