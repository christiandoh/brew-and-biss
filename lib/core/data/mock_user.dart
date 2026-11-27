class MockUser {
  const MockUser({required this.fullName, required this.email});

  final String fullName;
  final String email;
}

/// Profil mock utilisé sur les écrans Profil et Paramètres.
const MockUser mockUser = MockUser(
  fullName: 'Doh Lah Nundo Christian',
  email: 'christiandoh29@gmail.com',
);
