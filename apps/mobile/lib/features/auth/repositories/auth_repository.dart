import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:modawem_app/features/auth/models/auth_user_model.dart';
import 'package:modawem_app/features/auth/repositories/mock_auth_repository.dart';

abstract interface class AuthRepository {
  Future<AuthUserModel?> login(String identifier, String password);

  Future<AuthUserModel> signup({
    required String fullName,
    required String password,
    String? email,
    String? phone,
    String? avatarUrl,
  });

  Future<void> logout();

  Future<AuthUserModel?> restoreSession();
}

final authRepositoryProvider = Provider<MockAuthRepository>(
  (ref) => MockAuthRepository(),
);
