import 'package:flutter/material.dart';

import 'shad_brand.dart';

/// Legacy entry point kept for callers; renders the brand wordmark.
class ShadLogo extends StatelessWidget {
  final double size;
  final bool showText;
  const ShadLogo({super.key, this.size = 48, this.showText = true});

  @override
  Widget build(BuildContext context) => showText
      ? ShadBrand(ShadBrandKind.wordmark, height: size)
      : ShadBrand(ShadBrandKind.mark, height: size);
}
