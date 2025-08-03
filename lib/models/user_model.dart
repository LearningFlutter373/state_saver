import 'dart:convert';

class UserModel {
  final String name;
  final String email;
  final String password;

  UserModel({
    required this.name,
    required this.email,
    required this.password,
  });

  /// Convert UserModel to Map for SharedPreferences storage
  Map<String, String> toMap() {
    return {
      'name': name,
      'email': email,
      'password': password,
    };
  }

  /// Create UserModel from Map (retrieved from SharedPreferences)
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
    );
  }

  /// Convert Map<String, dynamic> to JSON String
  static String encodeToJson(UserModel user) {
    return '{"name":"${user.name}","email":"${user.email}","password":"${user.password}"}';
  }

  // Decode JSON string to UserModel
  static UserModel decodeFromJson(String jsonString) {
    final Map<String, dynamic> map = Map<String, dynamic>.from(
      json.decode(jsonString),
    );
    return UserModel.fromMap(map);
  }
}
