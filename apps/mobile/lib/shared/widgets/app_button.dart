import 'package:material_ui/material_ui.dart';
import 'package:modawem_app/core/theme/colors/app_tokens.dart';

enum ButtonVariant { primary, secondary, tertiary }

class VariantConfig {
  const VariantConfig({this.bgColor, this.fgColor, this.disabledBgColor});

  final Color? bgColor;
  final Color? fgColor;
  final Color? disabledBgColor;
}

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    this.variant = ButtonVariant.primary,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final ButtonVariant variant;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = context.appTokens;
    final isDisabled = onPressed == null;

    final Map<ButtonVariant, VariantConfig> buttonConfigMap = {
      ButtonVariant.primary: VariantConfig(
        bgColor: tokens.surfacePrimary,
        fgColor: tokens.textPrimary,
        disabledBgColor: tokens.surfaceDisabled,
      ),
      ButtonVariant.secondary: VariantConfig(fgColor: tokens.textAccent),
      ButtonVariant.tertiary: VariantConfig(fgColor: tokens.textAccent),
    };

    final VariantConfig(:bgColor, :fgColor, :disabledBgColor) =
        buttonConfigMap[variant]!;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: bgColor,
        disabledBackgroundColor: disabledBgColor,
        foregroundColor: fgColor,
        disabledForegroundColor: isDisabled && variant != ButtonVariant.primary
            ? tokens.surfaceDisabled
            : null,
        side: variant == ButtonVariant.secondary
            ? BorderSide(
                color: !isDisabled
                    ? tokens.surfacePrimary
                    : tokens.surfaceDisabled,
                width: 2,
              )
            : null,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        textStyle: Theme.of(context).textTheme.labelLarge!
            .copyWith(fontSize: 20, fontWeight: FontWeight.bold),
      ),

      child: variant == ButtonVariant.tertiary && !isDisabled
          ? Container(
              decoration: BoxDecoration(
                border: BoxBorder.fromLTRB(
                  bottom: BorderSide(width: 2, color: tokens.textAccent),
                ),
              ),

              child: Text(label),
            )
          : Text(label),
    );
  }
}
