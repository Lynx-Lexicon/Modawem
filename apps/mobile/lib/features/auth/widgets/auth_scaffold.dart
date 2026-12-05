import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modawem_app/core/theme/colors/app_tokens.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(15, 0, 15, 15),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appTokens.surfaceSecondaryStrong,

      body: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: SvgPicture.asset(
                "assets/images/welcome_bg_pattern.svg",
                alignment: Alignment.topCenter,
                fit: BoxFit.cover,
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: padding,

              child: CustomScrollView(
                slivers: [
                  SliverFillRemaining(hasScrollBody: false, child: child),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
