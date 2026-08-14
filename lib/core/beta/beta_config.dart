class BetaConfig {
  const BetaConfig({
    this.verboseLogging = false,
    this.enableDeveloperDiagnostics = false,
    this.featureFlags = const <String, bool>{},
    this.allowSafeRollback = true,
  });

  final bool verboseLogging;
  final bool enableDeveloperDiagnostics;
  final Map<String, bool> featureFlags;
  final bool allowSafeRollback;

  bool isEnabled(String feature) => featureFlags[feature] ?? false;
}
