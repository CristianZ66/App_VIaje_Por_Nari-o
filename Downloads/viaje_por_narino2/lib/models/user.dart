class UserModel {
  final String name;
  final String email;
  const UserModel({required this.name, required this.email});

  Map<String, String> toMap() => {'name': name, 'email': email};
  factory UserModel.fromMap(Map<String, dynamic> m) => UserModel(
        name: m['name'] ?? '',
        email: m['email'] ?? '',
      );
}
