import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modawem_app/core/router/routes.dart';
import 'package:modawem_app/core/theme/colors/app_tokens.dart';
import 'package:modawem_app/features/auth/auth_controller.dart';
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
  final formKey = GlobalKey<FormState>();
  bool showPassword = false;
  String email = '';
  String password = '';
  bool rememberMe = false;

  void _submit() {
    final formState = formKey.currentState!;

    if (!formState.validate()) {
      return;
    }

    formState.save();

    ref.read(authControllerProvider.notifier).login(email, password);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authControllerProvider, (_, newVal) {
      if (newVal is AsyncError) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("البيانات خاطئة! حاول من جديد!")),
        );
      }
    });

    final (isLoading, hasValue, value) = ref.watch(
      authControllerProvider.select(
        (state) => (state.isLoading, state.hasValue, state.value),
      ),
    );
    final isSubmitting = isLoading || (hasValue && value != null);
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      backgroundColor: context.appTokens.surfaceSecondaryStrong,

      body: AuthScaffold(
        padding: const EdgeInsets.fromLTRB(15, 30, 15, 15),

        child: Column(
          children: [
            const SizedBox(width: 200, child: Logo()),
            const SizedBox(height: 40),

            Form(
              key: formKey,

              child: Column(
                // MARK: Content
                children: [
                  AppTextFormField(
                    labelText: "البريد الإلكتروني",
                    hintText: "john.doe@example.com",
                    leading: const Icon(Icons.mail_outline_rounded),
                    onSaved: (newValue) {
                      if (newValue != null) email = newValue;
                    },
                  ),

                  const SizedBox(height: 10),

                  AppTextFormField(
                    labelText: "كلمة المرور",
                    hintText: "كلمة المرور",
                    leading: const Icon(Icons.lock_outline_rounded),
                    obscureText: !showPassword,

                    trailing: Material(
                      borderRadius: BorderRadius.circular(9999),

                      child: InkWell(
                        borderRadius: BorderRadius.circular(9999),
                        onTap: () {
                          setState(() {
                            showPassword = !showPassword;
                          });
                        },

                        child: Icon(
                          showPassword
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_rounded,
                        ),
                      ),
                    ),

                    onSaved: (newValue) {
                      if (newValue != null) password = newValue;
                    },
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            AppCheckbox(
                              value: rememberMe,
                              onChanged: (val) => {
                                setState(() {
                                  if (val != null) rememberMe = val;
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
                        label: "هل نسيت كلمة المرور؟",
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,

                    child: AppButton(
                      onPressed: isSubmitting ? null : _submit,
                      label: isSubmitting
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
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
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
                      label: "التسجيل بواسطة جوجل",
                      onPressed: () {},
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,

                    child: AppButton(
                      variant: ButtonVariant.secondary,
                      label: "إنشاء حساب جديد",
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
