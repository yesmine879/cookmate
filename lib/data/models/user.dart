// lib/data/models/user.dart
import 'package:hive/hive.dart';

part 'user.g.dart';

@HiveType(typeId: 1) // différent de Recipe (0)
class AppUser extends HiveObject {
  @HiveField(0)
  String id;      // on va utiliser l'email

  @HiveField(1)
  String name;

  @HiveField(2)
  String email;

  @HiveField(3)
  String password;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
  });
}
