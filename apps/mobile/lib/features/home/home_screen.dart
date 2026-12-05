import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:modawem_app/core/l10n/app_localizations_extension.dart';
import 'package:modawem_app/core/theme/colors/app_tokens.dart';
import 'package:modawem_app/features/auth/controllers/auth_controller.dart';
import 'package:modawem_app/shared/widgets/app_header.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppTokens(:surfaceWhite) = context.appTokens;

    final TextTheme(:titleLarge!) = Theme.of(context).textTheme;
    final titleStyleBase = titleLarge.copyWith(color: surfaceWhite);

    final fullName = ref.watch(
      authControllerProvider.select((s) => s.value!.fullName),
    );
    final firstName = fullName.split(" ")[0];

    return Scaffold(
      appBar: AppHeader(
        height: 130,

        child: Padding(
          padding: const EdgeInsets.fromLTRB(35, 10, 35, 0),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,

            children: [
              Text("صباح الخير", style: titleStyleBase),
              Text(
                "مرحباً بعودتك يا $firstName!",
                style: titleStyleBase.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ],
          ),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text(context.l10n.navBarHome)],
        ),
      ),
    );
  }
}
