// =============================================================================
// models/user_session.dart
// Currently logged in user details
// =============================================================================

class UserSession {
  final String username;
  final String displayName;
  final String avatarPath;
  final String memberSince;

  const UserSession({
    required this.username,
    required this.displayName,
    required this.avatarPath,
    required this.memberSince,
  });

  // Currently logged in user
  static const UserSession current = UserSession(
    username: 'JAJI',
    displayName: 'Jahidul Arafat',
    avatarPath: 'assets/images/user_avatar.jpg',
    memberSince: 'May 2026',
  );
}
