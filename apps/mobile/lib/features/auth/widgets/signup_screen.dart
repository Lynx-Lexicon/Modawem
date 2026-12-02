import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modawem_app/core/router/routes.dart';
import 'package:modawem_app/core/theme/colors/app_tokens.dart';
import 'package:modawem_app/core/toast/toast_service.dart';
import 'package:modawem_app/features/auth/controllers/auth_controller.dart';
import 'package:modawem_app/features/auth/controllers/signup_controller.dart';
import 'package:modawem_app/features/auth/widgets/auth_scaffold.dart';
import 'package:modawem_app/shared/widgets/app_button.dart';
import 'package:modawem_app/shared/widgets/app_text_form_field.dart';
import 'package:modawem_app/shared/widgets/logo.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() {
    return _SignupScreenState();
  }
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final formKey = GlobalKey<FormState>();

  String _fullName = "";
  String _email = "";
  String _phone = "";
  String _password = "";
  String _confirmPassword = "";

  bool _showPassword = false;
  bool _showConfirmPassword = false;

  void _submit() async {
    final formState = formKey.currentState!;

    if (!formState.validate()) {
      return;
    }

    formState.save();

    await ref
        .read(signupControllerProvider.notifier)
        .submitSignup(
      fullName: _fullName,
      password: _password,
      email: _email,
      phone: _phone,
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(signupControllerProvider, (prev, next) {
      if (next is AsyncError) {
        ToastService.error(
          title: const Text("بياناتك غير سليمة! صحح بياناتك!"),
        );
      }
    });

    final (isLoading) = ref.watch(
      signupControllerProvider.select((state) => (state.isLoading)),
    );
    final (hasValue, value) = ref.watch(
      authControllerProvider.select((state) => (state.hasValue, state.value)),
    );
    final isSubmitting = isLoading || (hasValue && value != null);

    return AuthScaffold(
      padding: const EdgeInsets.fromLTRB(15, 30, 15, 0),

      child: Column(
        children: [
          const Logo(widthScale: 0.6, flowDirection: Axis.horizontal),

          const SizedBox(height: 40),

          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                Form(
                  key: formKey,

                  child: Column(
                    spacing: 10,

                    children: [
                      AppTextFormField(
                        labelText: "الاسم",
                        hintText: "محمد خالد",
                        leading: const Icon(Icons.person_outline_rounded),
                        initialValue: _fullName,
                        onSaved: (v) =>
                        {
                          setState(() {
                            if (v != null) _fullName = v;
                          }),
                        },
                      ),

                      AppTextFormField(
                        labelText: "البريد الإلكتروني",
                        hintText: "john.doe@example.com",
                        leading: const Icon(Icons.mail_outline_rounded),
                        initialValue: _email,
                        onSaved: (v) =>
                        {
                          setState(() {
                            if (v != null) _email = v;
                          }),
                        },
                      ),

                      AppTextFormField(
                        keyboardType: TextInputType.number,
                        labelText: "رقم التليفون",
                        hintText: "012345690",
                        leading: const Icon(Icons.phone_outlined),
                        initialValue: _phone,
                        onSaved: (v) =>
                        {
                          setState(() {
                            if (v != null) _phone = v;
                          }),
                        },
                      ),

                      AppTextFormField(
                        labelText: "كلمة السر",
                        hintText: "كلمة السر",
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

                        initialValue: _password,
                        onSaved: (v) =>
                        {
                          setState(() {
                            if (v != null) _password = v;
                          }),
                        },
                      ),

                      AppTextFormField(
                        labelText: "تأكيد كلمة السر",
                        hintText: "تأكيد كلمة السر",
                        leading: const Icon(Icons.lock_outline_rounded),
                        obscureText: !_showConfirmPassword,
                        trailing: Material(
                          borderRadius: BorderRadius.circular(9999),

                          child: InkWell(
                            borderRadius: BorderRadius.circular(9999),
                            onTap: () {
                              setState(() {
                                _showConfirmPassword = !_showConfirmPassword;
                              });
                            },

                            child: Icon(
                              _showConfirmPassword
                                  ? Icons.visibility_rounded
                                  : Icons.visibility_off_rounded,
                            ),
                          ),
                        ),

                        initialValue: _confirmPassword,
                        onSaved: (v) =>
                        {
                          setState(() {
                            if (v != null) _confirmPassword = v;
                          }),
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    labelText: isSubmitting
                        ? "جاري إنشاء الحساب..."
                        : "إنشاء حساب",
                    onPressed: isSubmitting ? null : _submit,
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

                Column(
                  children: [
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
                        labelText: "لديك حساب؟ سجل الدخول الآن!",
                        onPressed: () {
                          const LoginRoute().go(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
