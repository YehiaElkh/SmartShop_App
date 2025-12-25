class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String city;
  final String filiere;
  final String etablissement;
  final String imagePath;

  UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
    required this.filiere,
    required this.etablissement,
    this.imagePath = 'assets/logo.png',
  });

  factory UserProfile.fromPrefs(Map<String, String?> data) {
    return UserProfile(
      name: data['name'] ?? 'Yehia_Elkh',
      email: data['email'] ?? 'yehiaelkh@example.com',
      phone: data['phone'] ?? '+212 600 000 000',
      city: data['city'] ?? 'Driouch',
      filiere: data['filiere'] ?? 'ROC2',
      etablissement: data['etablissement'] ?? 'ENIAD Berkane',
      imagePath: data['imagePath'] ?? 'assets/logo.png',
    );
  }

  Map<String, String> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'city': city,
      'filiere': filiere,
      'etablissement': etablissement,
      'imagePath': imagePath,
    };
  }
}
