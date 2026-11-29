import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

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
  configureDependencies();
  await getIt.allReady();
}
