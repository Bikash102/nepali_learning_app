class XPService {
  const XPService();

  int calculateLevel(int totalXp) {
    if (totalXp < 100) return 1;
    return 1 + (totalXp / 100).floor();
  }

  int calculateXpToNextLevel(int totalXp) {
    final level = calculateLevel(totalXp);
    return level * 100 - totalXp;
  }
}
