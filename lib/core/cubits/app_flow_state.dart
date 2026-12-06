import 'package:equatable/equatable.dart';

enum UserRole {
  patient,
  doctor,
}

enum AppFlowStatus {
  // Show it everytime to the user
  splash,

  /// User has not completed onboarding yet.
  onboarding,

  /// Login, signup, and forget password screens.
  auth,

  /// User is authenticated and should land on their role-specific shell.
  authenticated,
}

class AppFlowState extends Equatable {
  final AppFlowStatus status;
  final UserRole? role;

  const AppFlowState({
    required this.status,
    this.role,
  });

  const AppFlowState.splash() : this(status: AppFlowStatus.splash);

  const AppFlowState.onboarding() : this(status: AppFlowStatus.onboarding);

  const AppFlowState.auth() : this(status: AppFlowStatus.auth);

  const AppFlowState.authenticated(UserRole role)
      : this(status: AppFlowStatus.authenticated, role: role);

  @override
  List<Object?> get props => [status, role];
}
