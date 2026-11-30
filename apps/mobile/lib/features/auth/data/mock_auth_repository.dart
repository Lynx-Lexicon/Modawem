import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:modawem_app/dev-data/users.dart';
import 'package:modawem_app/features/auth/data/auth_repository.dart';
import 'package:modawem_app/features/auth/data/auth_user_model.dart';

class MockAuthRepository extends AsyncNotifier implements AuthRepository {
  @override
  Future<String?> build() async {
    return null;
  }

  @override
  Future<AuthUserModel?> login(String identifier, String password) async {
    final user = users
        .where((u) => u.email == identifier)
        .firstOrNull;

    if (user == null) {
      throw Exception("Incorrect Credentials!");
    }

    final passwordHashed = "$password-hashed";

    if (passwordHashed != user.passwordHash) {
      throw Exception("Incorrect Credentials!");
    }

    return user;
  }

  @override
  Future<AuthUserModel> signup({
    required String fullName,
    required String password,
    String? email,
    String? phone,
    String? avatarUrl,
  }) async {
    await Future.delayed((const Duration(seconds: 3)));

    final passwordHash = "$password-hashed";

    final identifierExists = users
        .where((u) => u.email == email)
        .isNotEmpty;

    if (identifierExists) {
      throw Exception("User Already Exists!");
    }

    final newUser = AuthUserModel(
      id: "${DateTime
          .now()
          .millisecondsSinceEpoch}-${fullName.toLowerCase()}",
      fullName: fullName,
      passwordHash: passwordHash,
      role: UserRole.patient,
    );

    users.add(newUser);

    return newUser;
  }

  @override
  Future<void> logout() async {
    await Future.delayed((const Duration(seconds: 3)));

    //   TODO: Clear Stored Tokens
  }

  @override
  Future<AuthUserModel> restoreSession() async {
    await Future.delayed((const Duration(seconds: 3)));
    return users[0];
  }
}
