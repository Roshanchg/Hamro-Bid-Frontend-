import 'package:uuid/uuid.dart';

class User {
  final String id;
  final String name;
  final String email;
  final DateTime createdAt;
  User({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
  });
  factory User.fromJson(Map<String, dynamic> j) {
    // "id":"5b961df4-7ee4-4c73-8a83-5ad96f406c5d",
    // "email":"chgroshan6@gmail.com",
    // "full_name":"Roshan Chaulagain",
    // "created_at":"2026-12-19T16:43:25.032466Z"

    return User(
      id: j["id"] as String,
      name: j["full_name"] as String,
      email: j["email"] as String,
      createdAt: DateTime.parse(j["created_at"] as String),
    );
  }
  Map<String, dynamic> toJson() => {
    "id": id,
    "full_name": name,
    "email": email,
    "created_at": createdAt.toIso8601String(),
  };
}
