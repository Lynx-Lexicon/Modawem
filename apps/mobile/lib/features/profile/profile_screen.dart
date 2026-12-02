import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modawem_app/core/l10n/app_localizations_extension.dart';
import 'package:modawem_app/features/auth/controllers/auth_controller.dart';
import 'package:modawem_app/shared/widgets/app_button.dart';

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
      appBar: AppBar(title: Text(context.l10n.navBarProfile)),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(context.l10n.navBarProfile),

            AppButton(
              variant: ButtonVariant.secondary,
              labelText: isLoggingOut ? "جاري تسجيل الخروج..." : "تسجيل الخروج",
              onPressed: isLoggingOut
                  ? null
                  : ref.read(authControllerProvider.notifier).logout,
            ),
          ],
        ),
      ),
    );
  }
}
