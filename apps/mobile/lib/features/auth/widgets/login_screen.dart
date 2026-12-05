import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:modawem_app/core/router/routes.dart';
import 'package:modawem_app/core/theme/colors/app_tokens.dart';
import 'package:modawem_app/core/toast/toast_service.dart';
import 'package:modawem_app/features/auth/controllers/auth_controller.dart';
import 'package:modawem_app/features/auth/controllers/login_controller.dart';
import 'package:modawem_app/features/auth/widgets/auth_scaffold.dart';
import 'package:modawem_app/shared/widgets/app_button.dart';
import 'package:modawem_app/shared/widgets/app_checkbox.dart';
import 'package:modawem_app/shared/widgets/app_text_form_field.dart';
import 'package:modawem_app/shared/widgets/logo.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _showPassword = false;
  String _email = '';
  String _password = '';
  bool _rememberMe = false;

  void _submit() {
    final formState = _formKey.currentState!;

    if (!formState.validate()) {
      return;
    }

    formState.save();

    ref.read(loginControllerProvider.notifier).submitLogin(_email, _password);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(loginControllerProvider, (_, newVal) {
      if (newVal is AsyncError) {
        ToastService.error(title: const Text("البيانات خاطئة! حاول من جديد!"));
      }
    });

    final (isLoading) = ref.watch(
      loginControllerProvider.select((state) => (state.isLoading)),
    );
    final (hasValue, value) = ref.watch(
      authControllerProvider.select((state) => (state.hasValue, state.value)),
    );
    final isSubmitting = isLoading || (hasValue && value != null);
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      backgroundColor: context.appTokens.surfaceSecondaryStrong,

      body: AuthScaffold(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),

        child: Column(
          children: [
            const Flexible(child: SizedBox(height: 40)),
            const Logo(),
            const SizedBox(height: 40),

            Form(
              key: _formKey,

              child: Column(
                // MARK: Content
                children: [
                  AppTextFormField(
                    labelText: "البريد الإلكتروني",
                    hintText: "john.doe@example.com",
                    leading: const Icon(Icons.mail_outline_rounded),
                    onSaved: (newValue) {
                      if (newValue != null) _email = newValue;
                    },
                  ),

                  const SizedBox(height: 10),

                  AppTextFormField(
                    labelText: "كلمة المرور",
                    hintText: "كلمة المرور",
                    leading: const Icon(Icons.lock_outline_rounded),
                    obscureText: !_showPassword,

                    trailing: Material(
                      borderRadius: BorderRadius.circular(9999),

                      child: InkWell(
                        borderRadius: BorderRadius.circular(9999),
                        onTap: () {
                          setState(() {
                            _showPassword = !_showPassword;
                          });
                        },

                        child: Icon(
                          _showPassword
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_rounded,
                        ),
                      ),
                    ),

                    onSaved: (newValue) {
                      if (newValue != null) _password = newValue;
                    },
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            AppCheckbox(
                              value: _rememberMe,
                              onChanged: (val) =>
                              {
                                setState(() {
                                  if (val != null) _rememberMe = val;
                                }),
                              },
                            ),

                            Text(
                              "تذكرني",
                              style: theme.textTheme.labelMedium!.copyWith(
                                color: context.appTokens.textAccent,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),

                      AppButton(
                        onPressed: () {},
                        variant: ButtonVariant.tertiary,
                        labelText: "هل نسيت كلمة المرور؟",
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,

                    child: AppButton(
                      onPressed: isSubmitting ? null : _submit,
                      labelText: isSubmitting
                          ? "جاري تسجيل الدخول..."
                          : "تسجيل الدخول",
                    ),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    spacing: 30,

                    children: [
                      Expanded(
                        child: Container(
                          color: context.appTokens.surfacePrimary,
                          height: 2,
                        ),
                      ),

                      Text(
                        "أو",
                        style: Theme
                            .of(context)
                            .textTheme
                            .labelLarge!
                            .copyWith(
                          fontSize: 18,
                          color: context.appTokens.surfacePrimary,
                        ),
                      ),

                      Expanded(
                        child: Container(
                          color: context.appTokens.surfacePrimary,
                          height: 2,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,

                    child: AppButton(
                      variant: ButtonVariant.secondary,
                      labelText: "التسجيل بواسطة جوجل",
                      onPressed: () {},
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,

                    child: AppButton(
                      variant: ButtonVariant.secondary,
                      labelText: "إنشاء حساب جديد",
                      onPressed: () {
                        const SignupRoute().push(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
