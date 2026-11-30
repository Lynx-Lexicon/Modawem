import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:modawem_app/features/auth/data/auth_repository.dart';
import 'package:modawem_app/features/auth/data/auth_user_model.dart';

class AuthController extends AsyncNotifier<AuthUserModel?> {
  AuthRepository get _authRepo => ref.read(authRepositoryProvider);

  @override
  Future<AuthUserModel?> build() async {
    final authRepo = _authRepo;

    // TODO: Get tokens from store
    final String? accessToken = await (() async {
      Future.delayed((const Duration(seconds: 2)));
      // return "access1234";
      return null;
    })();

    if (accessToken == null) {
      return null;
    }

    final currentUser = await authRepo.restoreSession();

    return currentUser;
  }

  void login(String identifier, String password) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() => _authRepo.login(identifier, password));
  }

  void signup({
    required String fullName,
    required String password,
    String? email,
    String? phone,
    String? avatarUrl,
  }) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(
      () async => await _authRepo.signup(
        fullName: fullName,
        password: password,
        avatarUrl: avatarUrl,
        email: email,
        phone: phone,
      ),
    );
  }

  void logout() async {
    state = const AsyncLoading();

    try {
      await _authRepo.logout();
    } finally {
      state = const AsyncData(null);
    }
  }
}

final authControllerProvider =
    AsyncNotifierProvider<AuthController, AuthUserModel?>(
      () => AuthController(),
    );
