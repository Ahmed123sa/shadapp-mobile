import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shadapp_client/core/luxe/tokens.dart';
import 'package:shadapp_client/generated/app_localizations.dart';
import 'package:shadapp_client/core/widgets/shad_brand.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

Future<TextStyle> _styleFor(WidgetTester tester, String lang, double size) async {
  late TextStyle style;
  await tester.pumpWidget(MaterialApp(
    locale: Locale(lang),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Builder(builder: (c) {
      style = Lx.display(c, size: size);
      return const SizedBox();
    }),
  ));
  return style;
}

void main() {
  group('brand palette (WCAG, measured)', () {
    // Text steps must hold 4.5:1 on every surface they can sit on.
    for (final bg in {'page': Lx.page, 'surface': Lx.surface, 'sheet': Lx.sheet}.entries) {
      for (final fg in {
        'ink': Lx.ink,
        'ink2': Lx.ink2,
        'muted': Lx.muted,
        'faint': Lx.faint,
        'crimsonInk': Lx.crimsonInk,
        'ok': Lx.ok,
        'wait': Lx.wait,
      }.entries) {
        test('${fg.key} on ${bg.key}', () {
          expect(_contrast(fg.value, bg.value), greaterThanOrEqualTo(4.5));
        });
      }
    }

    test('soft white on the crimson fill', () {
      expect(_contrast(Lx.ink, Lx.crimson), greaterThanOrEqualTo(4.5));
    });

    test('crimson is a fill only: it must never be used as text on charcoal', () {
      expect(_contrast(Lx.crimson, Lx.page), lessThan(3));
    });
  });

  group('brand type', () {
    testWidgets('english titles from 22px are Playfair italic', (tester) async {
      final s = await _styleFor(tester, 'en', 28);
      expect(s.fontFamily, Lx.serif);
      expect(s.fontStyle, FontStyle.italic);
    });

    testWidgets('english headings under 22px are Archivo SemiBold', (tester) async {
      final s = await _styleFor(tester, 'en', 16);
      expect(s.fontFamily, Lx.sans);
      expect(s.fontWeight, FontWeight.w600);
      expect(s.fontStyle, isNot(FontStyle.italic));
    });

    testWidgets('arabic keeps the Arabic family, never italic', (tester) async {
      final s = await _styleFor(tester, 'ar', 28);
      expect(s.fontFamily, Lx.arabic);
      expect(s.fontStyle, isNot(FontStyle.italic));
    });
  });

  group('brand logo', () {
    for (final kind in ShadBrandKind.values) {
      testWidgets('${kind.name} renders as an svg', (tester) async {
        await tester.pumpWidget(MaterialApp(
          home: Scaffold(body: ShadBrand(kind, height: 40)),
        ));
        await tester.pumpAndSettle();
        expect(find.byType(SvgPicture), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
