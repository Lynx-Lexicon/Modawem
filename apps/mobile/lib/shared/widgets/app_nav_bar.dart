import 'package:material_ui/material_ui.dart';

import 'package:modawem_app/core/theme/colors/app_tokens.dart';
import 'package:modawem_app/shared/widgets/app_button.dart';

// MARK: Navbar Destination Data
class AppNavDestinationData {
  AppNavDestinationData({
    Key? key,
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  Key? key;
  final IconData icon;
  final IconData activeIcon;
  final String label;
}

// MARK: Navbar Button
class _AppNavBarButton extends StatelessWidget {
  const _AppNavBarButton({
    super.key,
    required this._activeLabel,
    required this._label,
    required this._isActive,
    required this._onTap,
  });

  final Widget _activeLabel;
  final Widget _label;
  final bool _isActive;
  final VoidCallback _onTap;

  @override
  Widget build(BuildContext context) {
    final AppTokens(
      :textNeutralSubtler,
      :surfaceSecondaryStrong,
      :surfaceTertiaryWhite,
    ) = context.appTokens;

    return SizedBox.square(
      dimension: 55,

      child: AppButton(
        onPressed: _onTap,
        label: _isActive ? _activeLabel : _label,
        bgColor: _isActive ? surfaceTertiaryWhite : Colors.transparent,
        fgColor: _isActive ? surfaceSecondaryStrong : textNeutralSubtler,
      ),
    );
  }
}

// MARK: Navbar
class AppNavBar extends StatelessWidget {
  const AppNavBar({
    super.key,
    required this.destinations,
    required this.selectedDestination,
    required this.onSelectDestination,
  });

  final List<AppNavDestinationData> destinations;
  final int selectedDestination;
  final ValueChanged<int> onSelectDestination;

  @override
  Widget build(BuildContext context) {
    final AppTokens(:surfaceWhite, :surfaceSecondaryStrong) = context.appTokens;
    final int middleIndex = ((destinations.length - 1) / 2).floor();

    return SafeArea(
      child: Stack(
        children: [
          // MARK: Container
          Padding(
            padding: const EdgeInsets.only(top: 35),

            child: Container(
              decoration: BoxDecoration(
                color: surfaceWhite,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(36),
                ),
                boxShadow: [
                  BoxShadow(
                    color: surfaceSecondaryStrong.withValues(alpha: 0.16),
                    blurRadius: 12,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),

              child: Padding(
                padding: const EdgeInsets.all(7),

                child: Center(
                  heightFactor: 1,

                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 350),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                      children: [
                        for (final (i, d) in destinations.indexed) ...[
                          _AppNavBarButton(
                            key: d.key,
                            label: Icon(d.icon, size: 25),
                            activeLabel: Icon(d.activeIcon, size: 25),
                            isActive: selectedDestination == i,
                            onTap: () {
                              onSelectDestination(i);
                            },
                          ),

                          if (i == middleIndex) const SizedBox(width: 80),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // MARK: Button
          Align(
            alignment: Alignment.topCenter,
            heightFactor: 1,

            child: SizedBox.square(
              dimension: 70,

              child: AppButton(
                label: const Icon(Icons.add, size: 28),
                fgColor: surfaceWhite,
                bgColor: surfaceSecondaryStrong,
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
