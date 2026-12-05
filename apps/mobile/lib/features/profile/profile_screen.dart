import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modawem_app/core/l10n/app_localizations_extension.dart';
import 'package:modawem_app/core/theme/colors/app_tokens.dart';
import 'package:modawem_app/features/auth/controllers/auth_controller.dart';
import 'package:modawem_app/shared/widgets/app_button.dart';
import 'package:modawem_app/shared/widgets/app_header.dart';
import 'package:modawem_app/shared/widgets/placeholder_page_content.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (isLoading, hasValue, value) = ref.watch(
      authControllerProvider.select(
        (state) => (state.isLoading, state.hasValue, state.value),
      ),
    );

    final isLoggingOut = isLoading || (hasValue && value == null);

    return Scaffold(
      appBar: const AppHeader(
        child: PlaceholderPageContent(labelText: "حسابي"),
      ),

      body: Stack(
        alignment: Alignment.center,
        fit: StackFit.expand,

        children: [
          Center(child: Text(context.l10n.navBarProfile)),

          Positioned(
            bottom: 10,
            left: 20,
            right: 20,

            child: AppButton(
              variant: ButtonVariant.secondary,
              labelText: isLoggingOut ? "جاري تسجيل الخروج..." : "تسجيل الخروج",
              onPressed: isLoggingOut
                  ? null
                  : ref.read(authControllerProvider.notifier).logout,
              fgColor: context.appTokens.surfaceSecondaryStrong,
            ),
          ),
        ],
      ),
    );
  }
}
