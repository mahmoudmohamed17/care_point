import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../config/app_config.dart';
import '../di/di.dart';
import '../utils/custom_bloc_observer.dart';
import '../utils/initialize_hydrated_storage.dart';

Future<void> bootstrapApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = CustomBlocObserver();
  await Future.wait([
    EasyLocalization.ensureInitialized(),
    AppConfig.load(),
    initializeHydratedStorage(),
  ]);
  await Supabase.initialize(
    url: AppConfig.instance.supabaseUrl,
    publishableKey: AppConfig.instance.supabaseKey,
  );
  configureDependencies();
  await getIt.allReady();
}
