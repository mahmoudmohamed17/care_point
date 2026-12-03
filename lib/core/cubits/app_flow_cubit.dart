import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';

import '../routing/app_routes.dart';
import 'app_flow_state.dart';

@Singleton()
class AppFlowCubit extends HydratedCubit<AppFlowState> {
  AppFlowCubit() : super(AppFlowState.splash);

  static const String _stateKey = 'flow_state';

  static const Set<String> _authRoutes = {
    AppRoutes.login,
    AppRoutes.signup,
    AppRoutes.forgotPassword,
  };

  /// Resolves redirection logic based on current `AppFlowState` and `currentPath`.
  ///
  /// Covers all flow scenarios:
  /// - Splash screen: returns `null` so splash animations/initialization can finish.
  /// - [AppFlowState.onboarding]: guards all other routes and redirects to onboarding.
  /// - [AppFlowState.auth]: guards non-auth routes and redirects to login (allows login, signup, forgetPassword).
  /// - [AppFlowState.mainShell]: guards onboarding and auth routes and redirects to main shell.
  @Deprecated('Don\'t use it anymore.')
  String? resolveRedirect(String currentPath) {
    return switch (state) {
      // Initial launch: allow onboarding after splash; guard other routes back to splash.
      AppFlowState.splash when currentPath == AppRoutes.splash => null,

      // Guard: onboarding not done → always land on onboarding.
      AppFlowState.onboarding when currentPath != AppRoutes.onboarding => AppRoutes.onboarding,

      // Guard: unauthenticated → only allow auth routes, otherwise redirect to login.
      AppFlowState.auth when !_authRoutes.contains(currentPath) => AppRoutes.login,

      // Guard: authenticated/onboarding done → never show onboarding or auth routes again.
      AppFlowState.mainShell when currentPath == AppRoutes.onboarding || _authRoutes.contains(currentPath) =>
        AppRoutes.mainShell,

      // No redirect needed.
      _ => null,
    };
  }

  void completeLogin() => emit(AppFlowState.mainShell);

  void completeOnboarding() => emit(AppFlowState.auth);

  // TODO: Delete this later
  void returnToOnboarding() => emit(AppFlowState.auth);

  @override
  AppFlowState? fromJson(Map<String, dynamic> json) {
    try {
      final stateName = json[_stateKey] as String?;
      if (stateName != null) {
        return AppFlowState.values.byName(stateName);
      }
    } catch (_) {}
    return null;
  }

  @override
  Map<String, dynamic>? toJson(AppFlowState state) {
    return {_stateKey: state.name};
  }
}
