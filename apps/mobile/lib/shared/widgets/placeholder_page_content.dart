import 'package:material_ui/material_ui.dart';

import 'package:modawem_app/core/theme/colors/app_tokens.dart';

class PlaceholderPageContent extends StatelessWidget {
  const PlaceholderPageContent({super.key, required this._labelText});

  final String _labelText;

  @override
  Widget build(BuildContext context) {
    final AppTokens(:surfaceWhite) = context.appTokens;

    return Center(
      child: Column(
        children: [
          const SizedBox(height: 15),

          Text(
            _labelText,
            style: Theme
                .of(context)
                .textTheme
                .titleLarge!
                .copyWith(
              fontWeight: FontWeight.bold,
              color: surfaceWhite,
              fontSize: 30,
            ),
          ),
        ],
      ),
    );
  }
}
