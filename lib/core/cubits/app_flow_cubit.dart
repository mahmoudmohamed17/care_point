import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';

import '../routing/app_routes.dart';
import 'app_flow_state.dart';

@Singleton()
class AppFlowCubit extends HydratedCubit<AppFlowState> {
  AppFlowCubit() : super(const AppFlowState.splash());

  static const String _stateKey = 'flow_state';
  static const String _roleKey = 'user_role';

  static const Set<String> _authRoutes = {
    AppRoutes.login,
    AppRoutes.signup,
    AppRoutes.forgotPassword,
  };

  static const Set<String> _patientOnlyRoutes = {
    AppRoutes.mainShell,
    AppRoutes.doctorDetails,
  };

  static const Set<String> _doctorOnlyRoutes = {
    AppRoutes.doctorMainShell,
  };

  String _homeRouteForRole(UserRole? role) => switch (role) {
    UserRole.doctor => AppRoutes.doctorMainShell,
    UserRole.patient || null => AppRoutes.mainShell,
  };

  /// Resolves redirection logic based on current [AppFlowState] and [currentPath].
  ///
  /// Covers all flow and role scenarios:
  /// - Splash screen: returns `null` so splash animations/initialization can finish.
  /// - [AppFlowStatus.onboarding]: guards all other routes and redirects to onboarding.
  /// - [AppFlowStatus.auth]: guards non-auth routes and redirects to login.
  /// - [AppFlowStatus.authenticated]: guards onboarding/auth routes and cross-role routes,
  ///   redirecting each user to their role-specific home shell.
  String? resolveRedirect(String currentPath) {
    return switch (state.status) {
      // Initial launch: allow onboarding after splash; guard other routes back to splash.
      AppFlowStatus.splash when currentPath == AppRoutes.splash => null,

      // Guard: onboarding not done -> always land on onboarding.
      AppFlowStatus.onboarding when currentPath != AppRoutes.onboarding => AppRoutes.onboarding,

      // Guard: unauthenticated -> only allow auth routes, otherwise redirect to login.
      AppFlowStatus.auth when !_authRoutes.contains(currentPath) => AppRoutes.login,

      // Guard: authenticated -> redirect away from onboarding/auth and enforce role boundaries.
      AppFlowStatus.authenticated => _resolveAuthenticatedRedirect(currentPath),

      // No redirect needed.
      _ => null,
    };
  }

  String? _resolveAuthenticatedRedirect(String currentPath) {
    final String homeRoute = _homeRouteForRole(state.role);

    if (currentPath == AppRoutes.splash || currentPath == AppRoutes.onboarding || _authRoutes.contains(currentPath)) {
      return homeRoute;
    }

    if (state.role == UserRole.patient && _doctorOnlyRoutes.contains(currentPath)) {
      return AppRoutes.mainShell;
    }

    if (state.role == UserRole.doctor && _patientOnlyRoutes.contains(currentPath)) {
      return AppRoutes.doctorMainShell;
    }

    return null;
  }

  void navigateToAuthenticated({UserRole role = UserRole.patient}) => emit(AppFlowState.authenticated(role));

  void navigateToAuth() => emit(const AppFlowState.auth());

  @override
  AppFlowState? fromJson(Map<String, dynamic> json) {
    try {
      final String? stateName = json[_stateKey] as String?;
      if (stateName == null) return null;

      final AppFlowStatus status = AppFlowStatus.values.byName(stateName);
      final String? roleName = json[_roleKey] as String?;
      final UserRole? role = roleName != null ? UserRole.values.byName(roleName) : null;

      if (status == AppFlowStatus.authenticated) {
        return AppFlowState.authenticated(role ?? UserRole.patient);
      }
      return AppFlowState(status: status, role: role);
    } catch (_) {}
    return null;
  }

  @override
  Map<String, dynamic>? toJson(AppFlowState state) {
    return {
      _stateKey: state.status.name,
      _roleKey: state.role?.name,
    };
  }
}
