import 'dart:async';

import 'package:modawem_app/features/auth/controllers/auth_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  @override
  FutureOr<void> build() {}

  Future<void> submitLogin(String identifier, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () async =>
          ref.read(authControllerProvider.notifier).login(identifier, password),
    );
  }
}
