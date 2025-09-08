import 'package:flutter_svg/flutter_svg.dart';

extension AssetExtensions on String {
  SvgPicture toSvg({
    double? size,
  }) => SvgPicture.asset(
    this,
    width: size,
    height: size,
  );
}
