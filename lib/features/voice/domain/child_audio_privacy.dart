class ChildAudioPrivacy {
  const ChildAudioPrivacy({
    required this.enableSecureStorage,
    required this.requireParentConsent,
    required this.allowOfflineUse,
  });

  final bool enableSecureStorage;
  final bool requireParentConsent;
  final bool allowOfflineUse;
}
