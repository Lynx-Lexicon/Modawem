import 'package:modawem_app/features/auth/models/auth_user_model.dart';

final users = [
  const AuthUserModel(
    id: "abc123",
    fullName: 'Nurullah Yasser',
    email: 'nourullah@modawem.com',
    passwordHash: "test1234-hashed",
    role: UserRole.admin,
  ),
];
