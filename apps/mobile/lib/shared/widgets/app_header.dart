import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'package:modawem_app/core/theme/colors/app_tokens.dart';
import 'package:modawem_app/shared/widgets/app_button.dart';
import 'package:modawem_app/shared/widgets/logo.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key, this._child, this._height = kToolbarHeight + 50});

  final double _height;
  final Widget? _child;

  @override
  Widget build(BuildContext context) {
    final AppTokens(:surfaceWhite, :surfaceSecondaryStrong) = context.appTokens;

    return Material(
      color: surfaceSecondaryStrong,
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
      clipBehavior: Clip.hardEdge,

      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: SvgPicture.asset(
                "assets/images/header_bg_pattern.svg",
                alignment: Alignment.topCenter,
              ),
            ),
          ),

          SafeArea(
            bottom: false,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,

              children: [
                Stack(
                  fit: StackFit.passthrough,

                  children: [
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 5),

                        child: Logo.image(widthScale: 0.2),
                      ),
                    ),

                    Positioned(
                      left: 25,
                      top: 0,
                      bottom: 0,

                      child: Center(
                        child: SizedBox.square(
                          dimension: 40,

                          child: AppButton(
                            variant: ButtonVariant.secondary,
                            onPressed: () {},
                            label: const Icon(
                              Icons.notifications_outlined,
                              size: 24,
                            ),
                            padding: EdgeInsets.zero,
                            fgColor: surfaceWhite,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                ?_child,
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(_height);
}
