import 'dart:async';

import 'package:modawem_app/dev-data/local_store.dart';
import 'package:modawem_app/dev-data/users.dart';
import 'package:modawem_app/features/auth/models/auth_user_model.dart';
import 'package:modawem_app/features/auth/repositories/auth_repository.dart';

class MockAuthRepository implements AuthRepository {
  @override
  Future<AuthUserModel?> login(String identifier, String password) async {
    // await Future.delayed(const Duration(seconds: 3));

    final user = users.where((u) => u.email == identifier).firstOrNull;

    if (user == null) {
      throw Exception("Incorrect Credentials!");
    }

    final passwordHashed = "$password-hashed";

    if (passwordHashed != user.passwordHash) {
      throw Exception("Incorrect Credentials!");
    }

    localStore["auth"]["access_token"] = user.id;
    localStore["auth"]["refresh_token"] = "${user.id}-refresh";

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
    // await Future.delayed((const Duration(seconds: 3)));

    final passwordHash = "$password-hashed";

    final identifierExists = users.where((u) => u.email == email).isNotEmpty;

    if (identifierExists) {
      throw Exception("User Already Exists!");
    }

    final newUser = AuthUserModel(
      id: "${DateTime.now().millisecondsSinceEpoch}-${fullName.toLowerCase()}",
      fullName: fullName,
      passwordHash: passwordHash,
      email: email ?? "",
      phone: phone ?? "",
      role: UserRole.patient,
    );

    users.add(newUser);

    localStore["auth"]["access_token"] = newUser.id;
    localStore["auth"]["refresh_token"] = "${newUser.id}-refresh";

    return newUser;
  }

  @override
  Future<void> logout() async {
    // await Future.delayed((const Duration(seconds: 3)));

    localStore["auth"]["access_token"] = null;
    localStore["auth"]["refresh_token"] = null;
  }

  @override
  Future<AuthUserModel?> restoreSession() async {
    // await Future.delayed((const Duration(seconds: 3)));
    localStore["auth"]["access_token"] = "abc123";
    localStore["auth"]["refresh_token"] = "abc123-refresh";

    final {"access_token": accessToken, "refresh_token": refreshToken} =
        localStore["auth"];

    if (accessToken == null || refreshToken == null) {
      await logout();
      return null;
    }

    final user = users.where((u) => u.id == accessToken).firstOrNull;

    if (user == null) {
      await logout();
    }

    return user;
  }
}
