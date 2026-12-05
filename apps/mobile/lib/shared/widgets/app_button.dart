import 'package:material_ui/material_ui.dart';

import 'package:modawem_app/core/theme/colors/app_tokens.dart';

enum ButtonVariant { primary, secondary, tertiary }

class VariantConfig {
  const VariantConfig({
    this.bgColor,
    required this.fgColor,
    this.disabledBgColor,
  });

  final Color? bgColor;
  final Color fgColor;
  final Color? disabledBgColor;
}

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this._onPressed,
    this._variant = ButtonVariant.primary,
    this._label,
    this._labelText,
    this._bgColor,
    this._fgColor,
    this._padding,
  }) : assert(
         (_label != null) ^ (_labelText != null),
         "You have to pass either a label widget or a labelText string, but not both!",
       );

  final VoidCallback? _onPressed;
  final ButtonVariant _variant;
  final String? _labelText;
  final Widget? _label;
  final Color? _bgColor;
  final Color? _fgColor;
  final EdgeInsetsGeometry? _padding;

  @override
  Widget build(BuildContext context) {
    final tokens = context.appTokens;
    final isDisabled = _onPressed == null;
    final child = _label ?? Text(_labelText!);

    final Map<ButtonVariant, VariantConfig> buttonConfigMap = {
      ButtonVariant.primary: VariantConfig(
        bgColor: tokens.surfacePrimary,
        fgColor: tokens.textPrimary,
        disabledBgColor: tokens.surfaceDisabled,
      ),
      ButtonVariant.secondary: VariantConfig(fgColor: tokens.textAccent),
      ButtonVariant.tertiary: VariantConfig(fgColor: tokens.textAccent),
    };

    var VariantConfig(:bgColor, :fgColor, :disabledBgColor) =
        buttonConfigMap[_variant]!;

    fgColor = _fgColor ?? fgColor;
    bgColor = _bgColor ?? bgColor;

    return TextButton(
      onPressed: _onPressed,
      style: TextButton.styleFrom(
        backgroundColor: bgColor,
        disabledBackgroundColor: disabledBgColor,
        foregroundColor: fgColor,
        disabledForegroundColor: isDisabled && _variant != ButtonVariant.primary
            ? tokens.surfaceDisabled
            : null,
        side: _variant == ButtonVariant.secondary
            ? BorderSide(
                color: !isDisabled ? fgColor : tokens.surfaceDisabled,
                width: 2,
              )
            : null,
        padding:
            _padding ??
            const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        textStyle: Theme.of(context).textTheme.labelLarge!
            .copyWith(fontSize: 20, fontWeight: FontWeight.bold),
      ),

      child: _variant == ButtonVariant.tertiary && !isDisabled
          // Tertiary Button's Underline
          ? Container(
              decoration: BoxDecoration(
                border: BoxBorder.fromLTRB(
                  bottom: BorderSide(width: 2, color: fgColor),
                ),
              ),

              child: child,
            )
          : child,
    );
  }
}
