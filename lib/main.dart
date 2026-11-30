import 'package:easy_localization/easy_localization.dart';
import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'core/bootstrap/bootstrap_app.dart';
import 'core/utils/locale_manager.dart';
import 'my_app.dart';

void main() async {
  await bootstrapApp();

  runApp(
    DevicePreview(
      enabled: !kDebugMode,
      builder: (BuildContext context) {
        return EasyLocalization(
          path: LocaleManager.translationPath,
          supportedLocales: LocaleManager.supportedLocales,
          startLocale: LocaleManager.initialLocale,
          fallbackLocale: LocaleManager.fallbackLocale,
          child: const MyApp(),
        );
      },
    ),
  );
}
