import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:modawem_app/features/auth/models/auth_user_model.dart';
import 'package:modawem_app/features/auth/repositories/auth_repository.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  AuthRepository get _authRepo => ref.read(authRepositoryProvider);

  @override
  FutureOr<AuthUserModel?> build() async {
    final currentUser = await _authRepo.restoreSession();

    return currentUser;
  }

  Future<void> login(String identifier, String password) async {
    state = const AsyncLoading();
    state = AsyncData(await _authRepo.login(identifier, password));
  }

  Future<void> signup({
    required String fullName,
    required String password,
    String? email,
    String? phone,
    String? avatarUrl,
  }) async {
    state = const AsyncLoading();
    state = AsyncData(
      await _authRepo.signup(
        fullName: fullName,
        password: password,
        avatarUrl: avatarUrl,
        email: email,
        phone: phone,
      ),
    );
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    try {
      await _authRepo.logout();
    } finally {
      state = const AsyncData(null);
    }
  }
}
