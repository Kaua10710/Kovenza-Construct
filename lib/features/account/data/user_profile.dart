class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.siteManagerEnabledAt,
  });

  final String name;
  final String email;

  /// Quando a categoria "Responsável pela Obra" foi habilitada (null = não habilitada).
  final DateTime? siteManagerEnabledAt;

  String get firstName => name.split(' ').first;
}

/// Fonte do perfil do usuário logado (dados de demonstração).
class UserProfileRepository {
  const UserProfileRepository();

  UserProfile fetchCurrent() => UserProfile(
    name: 'Rafael Moreira',
    email: 'rafael@email.com',
    siteManagerEnabledAt: DateTime(2026, 6, 18),
  );
}
