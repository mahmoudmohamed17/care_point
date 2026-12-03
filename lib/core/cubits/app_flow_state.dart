enum AppFlowState {
  // Show it everytime to the user
  splash,

  /// User has not completed onboarding yet.
  onboarding,

  /// Login, signup, and forget password screens.
  auth,

  /// User has completed onboarding and should land on the main shell (Main View).
  mainShell,
}
