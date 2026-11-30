import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

enum _LogoVariant { both, image, text }

class Logo extends StatelessWidget {
  const Logo({
    super.key,
    this._flowDirection = Axis.vertical,
    this._widthScale = 1,
    this._spacing,
  }) : _variant = _LogoVariant.both;

  const Logo.image({super.key, this._widthScale, this._spacing})
    : _flowDirection = Axis.vertical,
      _variant = _LogoVariant.image;

  const Logo.text({super.key, this._widthScale, this._spacing})
    : _flowDirection = Axis.vertical,
      _variant = _LogoVariant.text;

  final Axis _flowDirection;
  final _LogoVariant _variant;
  final double? _widthScale;
  final double? _spacing;

  @override
  Widget build(BuildContext context) {
    const logoImageAsset = "assets/images/modawem_logo.svg";
    const logoTextAsset = "assets/images/modawem_logo_text.svg";
    final widthScale = _widthScale ?? 1;

    final content = switch (_variant) {
      _LogoVariant.image => SvgPicture.asset(logoImageAsset),
      _LogoVariant.text => SvgPicture.asset(logoTextAsset),
      _LogoVariant.both => Flex(
        direction: _flowDirection,
        spacing: _spacing ?? 15,

        children: [
          SvgPicture.asset(logoImageAsset),
          SvgPicture.asset(logoTextAsset),
        ],
      ),
    };

    final fitted = FittedBox(fit: BoxFit.scaleDown, child: content);

    if (_widthScale != null) {
      return FractionallySizedBox(widthFactor: widthScale, child: fitted);
    }

    return fitted;
  }
}
