import 'package:material_ui/material_ui.dart';
import 'package:modawem_app/core/router/routes.dart';
import 'package:modawem_app/core/theme/colors/app_tokens.dart';
import 'package:modawem_app/features/auth/widgets/auth_scaffold.dart';
import 'package:modawem_app/shared/widgets/app_button.dart';
import 'package:modawem_app/shared/widgets/app_text_form_field.dart';
import 'package:modawem_app/shared/widgets/logo.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() {
    return _SignupScreenState();
  }
}

class _SignupScreenState extends State<SignupScreen> {
  String fullName = "";
  String email = "";
  String phone = "";
  String password = "";
  String confirmPassword = "";

  bool showPassword = false;
  bool showConfirmPassword = false;

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      padding: const EdgeInsets.fromLTRB(15, 30, 15, 15),

      child: Column(
        children: [
          const Logo(widthScale: 0.6, flowDirection: Axis.horizontal),

          const SizedBox(height: 40),

          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                Column(
                  spacing: 10,

                  children: [
                    AppTextFormField(
                      labelText: "الاسم",
                      hintText: "محمد إبراهيم",
                      leading: const Icon(Icons.person_outline_rounded),
                      initialValue: fullName,
                      onSaved: (v) => {
                        setState(() {
                          if (v != null) fullName = v;
                        }),
                      },
                    ),

                    AppTextFormField(
                      labelText: "البريد الإلكتروني",
                      hintText: "john.doe@example.com",
                      leading: const Icon(Icons.mail_outline_rounded),
                      onSaved: (v) => {
                        setState(() {
                          if (v != null) email = v;
                        }),
                      },
                    ),

                    AppTextFormField(
                      keyboardType: TextInputType.number,
                      labelText: "رقم التليفون",
                      hintText: "012345690",
                      leading: const Icon(Icons.phone_outlined),
                    ),

                    AppTextFormField(
                      labelText: "كلمة السر",
                      hintText: "كلمة السر",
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

                      onSaved: (v) => {
                        setState(() {
                          if (v != null) password = v;
                        }),
                      },
                    ),

                    AppTextFormField(
                      labelText: "تأكيد كلمة السر",
                      hintText: "تأكيد كلمة السر",
                      leading: const Icon(Icons.lock_outline_rounded),
                      obscureText: !showConfirmPassword,
                      trailing: Material(
                        borderRadius: BorderRadius.circular(9999),

                        child: InkWell(
                          borderRadius: BorderRadius.circular(9999),
                          onTap: () {
                            setState(() {
                              showConfirmPassword = !showConfirmPassword;
                            });
                          },

                          child: Icon(
                            showConfirmPassword
                                ? Icons.visibility_rounded
                                : Icons.visibility_off_rounded,
                          ),
                        ),
                      ),

                      onSaved: (v) => {
                        setState(() {
                          if (v != null) confirmPassword = v;
                        }),
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: AppButton(label: "إنشاء حساب", onPressed: () {}),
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

                Column(
                  children: [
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
                        label: "لديك حساب؟ سجل الدخول الآن!",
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
