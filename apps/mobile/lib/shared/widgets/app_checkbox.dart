import 'package:material_ui/material_ui.dart';
import 'package:modawem_app/core/theme/colors/app_tokens.dart';

class AppCheckbox extends StatelessWidget {
  const AppCheckbox({super.key, required this.value, this.onChanged});

  final bool value;
  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final tokens = context.appTokens;

    return Checkbox(
      value: value,
      onChanged: onChanged,

      shape: const CircleBorder(),
      side: BorderSide(width: 2, color: tokens.surfaceWhite),
      fillColor: WidgetStateProperty.fromMap({
        WidgetState.disabled: tokens.surfaceDisabled,
        WidgetState.selected & WidgetState.hovered: tokens.surfacePrimaryStrong,
        WidgetState.selected: tokens.surfacePrimary,
        WidgetState.any: tokens.surfaceWhite,
      }),
    );
  }
}
