import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/doctor_details/presentation/doctor_details_screen.dart';
import '../../features/main_shell/main_shell.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../cubits/app_flow_cubit.dart';
import '../di/di.dart';
import 'app_routes.dart';
import 'go_router_listenable_builder.dart';
import 'page_transition_builder.dart';

class AppRouter {
  static final GoRouter router = _createRouter();

  static GoRouter _createRouter() {
    final AppFlowCubit appFlowCubit = getIt<AppFlowCubit>();

    return GoRouter(
      refreshListenable: GoRouterListenableBuilder(appFlowCubit.stream),
      redirect: (context, state) => appFlowCubit.resolveRedirect(state.matchedLocation),
      routes: [
        _route(
          AppRoutes.splash,
          builder: (context, state) => SplashScreen(
            onFinished: () => context.push(AppRoutes.onboarding),
          ),
        ),
        _route(
          AppRoutes.onboarding,
          builder: (context, state) => const OnboardingScreen(),
          transition: PageTransitionType.fadeSlide,
        ),
        _route(
          AppRoutes.mainShell,
          builder: (context, state) => const MainShell(),
          transition: PageTransitionType.fadeSlide,
        ),
        _route(
          AppRoutes.doctorDetails,
          builder: (context, state) => const DoctorDetailsScreen(),
          transition: PageTransitionType.fadeSlide,
        ),
      ],
    );
  }

  static GoRoute _route(
    String path, {
    required Widget Function(BuildContext context, GoRouterState state) builder,
    String? Function(BuildContext context, GoRouterState state)? redirect,
    List<RouteBase> routes = const [],
    PageTransitionType transition = PageTransitionType.platformAdaptive,
  }) {
    return GoRoute(
      path: path,
      redirect: redirect,
      routes: routes,
      pageBuilder: (context, state) {
        final child = builder(context, state);
        return PageTransitionBuilder.build(
          child: child,
          key: state.pageKey,
          transition: transition,
        );
      },
    );
  }
}
