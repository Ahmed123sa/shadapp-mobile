import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../luxe/tokens.dart';

/// The three brand logo cuts supplied by the identity pack. All are the
/// single-colour (white) artwork with no red dot; the colour is applied here
/// so one asset serves every surface.
enum ShadBrandKind {
  /// "d." monogram (app-icon glyph).
  mark('assets/images/brand/shad-mark.svg'),

  /// "Shad." wordmark.
  wordmark('assets/images/brand/shad-wordmark.svg'),

  /// "Shad. Management" horizontal lockup.
  horizontal('assets/images/brand/shad-logo-horizontal.svg');

  final String asset;
  const ShadBrandKind(this.asset);
}

class ShadBrand extends StatelessWidget {
  final ShadBrandKind kind;
  final double height;
  final Color color;
  const ShadBrand(this.kind, {super.key, required this.height, this.color = Lx.ink});

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
        kind.asset,
        height: height,
        semanticsLabel: 'Shad',
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
}
