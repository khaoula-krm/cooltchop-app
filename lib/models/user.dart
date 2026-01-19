class User {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String? profileImageUrl;
  final String? coverImageUrl;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.profileImageUrl,
    this.coverImageUrl,
  });

  String get fullName => '$firstName $lastName';
}

// Utilisateur de démonstration
final demoUser = User(
  id: '1',
  firstName: 'Kenza',
  lastName: 'Amoura',
  email: 'kenzaamoura@e-polytechnique.ma',
  phoneNumber: null,
  profileImageUrl: 'assets/images/profile.jpg',
  coverImageUrl: 'assets/images/cover.jpg',
);
