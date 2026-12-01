import 'package:modawem_app/features/auth/controllers/auth_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'signup_controller.g.dart';

@riverpod
class SignupController extends _$SignupController {
  @override
  FutureOr<void> build() {}

  Future<void> submitSignup({
    required String fullName,
    required String password,
    String? email,
    String? phone,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () async => await ref
          .read(authControllerProvider.notifier)
          .signup(
            fullName: fullName,
            password: password,
            email: email,
            phone: phone,
          ),
    );
  }
}
