import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../config/network/connectivity_cubit.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/doctor_details/presentation/doctor_details_screen.dart';
import '../../features/main_shell/doctor_main_shell.dart';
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
        ),
        _shellRoute(
          builder: (context, state, child) => BlocProvider(
            create: (context) => getIt<ConnectivityCubit>(),
            child: child,
          ),
          routes: [
            _route(
              AppRoutes.login,
              builder: (context, state) => const LoginScreen(),
            ),
            _route(
              AppRoutes.signup,
              builder: (context, state) => const SignupScreen(),
            ),
          ],
        ),
        _route(
          AppRoutes.mainShell,
          builder: (context, state) => const MainShell(),
        ),
        _route(
          AppRoutes.doctorMainShell,
          builder: (context, state) => const DoctorMainShell(),
        ),
        _route(
          AppRoutes.doctorDetails,
          builder: (context, state) => const DoctorDetailsScreen(),
        ),
      ],
    );
  }

  static GoRoute _route(
    String path, {
    required Widget Function(BuildContext context, GoRouterState state) builder,
    String? Function(BuildContext context, GoRouterState state)? redirect,
    List<RouteBase> routes = const [],
    PageTransitionType transition = PageTransitionType.fadeSlide,
  }) {
    return GoRoute(
      path: path,
      redirect: redirect,
      routes: routes,
      pageBuilder: (context, state) {
        final Widget child = builder(context, state);
        return PageTransitionBuilder.build(
          child: child,
          key: state.pageKey,
          transition: transition,
        );
      },
    );
  }

  static ShellRoute _shellRoute({
    required List<RouteBase> routes,
    Widget Function(BuildContext context, GoRouterState state, Widget child)? builder,
    GlobalKey<NavigatorState>? navigatorKey,
    String? Function(BuildContext context, GoRouterState state)? redirect,
    PageTransitionType transition = PageTransitionType.fadeSlide,
  }) {
    return ShellRoute(
      navigatorKey: navigatorKey,
      redirect: redirect,
      routes: routes,
      pageBuilder: (context, state, child) {
        final Widget shellChild = builder != null ? builder(context, state, child) : child;
        return PageTransitionBuilder.build(
          child: shellChild,
          key: state.pageKey,
          transition: transition,
        );
      },
    );
  }
}
