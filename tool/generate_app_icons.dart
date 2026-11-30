// Renders the Xây POS mark (AppLogo, the same painter the app draws) into the
// Android launcher icons and the Google Play listing icon.
//
// Run from the project root after changing the logo:
//   flutter test tool/generate_app_icons.dart
//
// Writes:
//   android/app/src/main/res/mipmap-*/ic_launcher.png            Android 5-7
//   android/app/src/main/res/mipmap-*/ic_launcher_foreground.png Android 8+
//   android/app/src/main/res/mipmap-*/ic_launcher_monochrome.png Android 13+
//   store/google_play/icon-512.png                               Play listing
// The adaptive icon itself is mipmap-anydpi-v26/ic_launcher.xml, with the
// white background in values/colors.xml.
import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/features/auth/presentation/widgets/brand_logo.dart';

const _res = 'android/app/src/main/res';

/// mipmap density → pixels per dp.
const _densities = {
  'mdpi': 1.0,
  'hdpi': 1.5,
  'xhdpi': 2.0,
  'xxhdpi': 3.0,
  'xxxhdpi': 4.0,
};

/// Adaptive icon layers are 108 dp; launchers show the middle 72 dp and may
/// mask it down to a 66 dp circle.
const _layerDp = 108.0;
const _visibleDp = 72.0;

/// dp per unit of the 64-unit logo grid: keeps the mark's farthest corner
/// about 31 dp from the centre, inside the 33 dp safe radius.
const _adaptiveUnit = 0.8;

/// Legacy icon: a 44 dp white tile in the 48 dp icon, mark a little smaller.
const _legacyDp = 48.0;
const _legacyTileDp = 44.0;
const _legacyUnit = 0.6;

const _tileBorder = Color(0xFFDCE3EC);

void main() {
  testWidgets('generate the app icons', (tester) async {
    final centre = await _markCentreOffset(tester);

    Widget mark(double unit) => Transform.translate(
      offset: centre * unit,
      child: AppLogo(size: 64 * unit),
    );

    final foreground = SizedBox.square(
      dimension: _layerDp,
      child: Center(child: mark(_adaptiveUnit)),
    );
    final legacy = SizedBox.square(
      dimension: _legacyDp,
      child: Center(
        child: SizedBox.square(
          dimension: _legacyTileDp,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _tileBorder, width: 0.75),
            ),
            child: Center(child: mark(_legacyUnit)),
          ),
        ),
      ),
    );
    // What the launcher shows: the visible middle of the white adaptive
    // icon. Google Play rounds the corners itself.
    final playIcon = ColoredBox(
      color: Colors.white,
      child: SizedBox.square(
        dimension: _visibleDp,
        child: Center(child: mark(_adaptiveUnit)),
      ),
    );

    for (final MapEntry(key: density, value: scale) in _densities.entries) {
      final dir = '$_res/mipmap-$density';
      final fg = await _render(tester, foreground, _layerDp, scale);
      await _writePng(tester, fg, '$dir/ic_launcher_foreground.png');
      await _writePng(
        tester,
        await _monochrome(tester, fg),
        '$dir/ic_launcher_monochrome.png',
      );
      await _writePng(
        tester,
        await _render(tester, legacy, _legacyDp, scale),
        '$dir/ic_launcher.png',
      );
    }
    await _writePng(
      tester,
      await _render(tester, playIcon, _visibleDp, 512 / _visibleDp),
      'store/google_play/icon-512.png',
    );
  });
}

/// How far (in logo units) to shift AppLogo so the visible mark, not its
/// 64-unit box, sits in the middle.
Future<Offset> _markCentreOffset(WidgetTester tester) async {
  const scale = 10.0;
  final image = await _render(tester, const AppLogo(size: 64), 64, scale);
  final bytes = await _pixels(tester, image);
  var (minX, minY, maxX, maxY) = (image.width, image.height, -1, -1);
  for (var y = 0; y < image.height; y++) {
    for (var x = 0; x < image.width; x++) {
      if (bytes[(y * image.width + x) * 4 + 3] > 8) {
        minX = math.min(minX, x);
        maxX = math.max(maxX, x);
        minY = math.min(minY, y);
        maxY = math.max(maxY, y);
      }
    }
  }
  final centre = Offset((minX + maxX + 1) / 2, (minY + maxY + 1) / 2) / scale;
  return const Offset(32, 32) - centre;
}

Future<ui.Image> _render(
  WidgetTester tester,
  Widget child,
  double logicalSize,
  double pixelRatio,
) async {
  final key = GlobalKey();
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: RepaintBoundary(
          key: key,
          child: SizedBox.square(dimension: logicalSize, child: child),
        ),
      ),
    ),
  );
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  return (await tester.runAsync(
    () => boundary.toImage(pixelRatio: pixelRatio),
  ))!;
}

Future<Uint8List> _pixels(WidgetTester tester, ui.Image image) async {
  final data = await tester.runAsync(
    () => image.toByteData(format: ui.ImageByteFormat.rawStraightRgba),
  );
  return data!.buffer.asUint8List();
}

/// Themed icons use only the alpha channel, so the white screen and keys are
/// cut out of the terminal instead of disappearing into it.
Future<ui.Image> _monochrome(WidgetTester tester, ui.Image image) async {
  final src = await _pixels(tester, image);
  final out = Uint8List(src.length);
  for (var i = 0; i < src.length; i += 4) {
    final lightest = math.min(src[i], math.min(src[i + 1], src[i + 2]));
    final whiteness = ((lightest - 8) / (255 - 8)).clamp(0.0, 1.0);
    // Black, so premultiplied and straight alpha are the same bytes.
    out[i + 3] = (src[i + 3] * (1 - whiteness)).round();
  }
  return (await tester.runAsync(() {
    final done = Completer<ui.Image>();
    ui.decodeImageFromPixels(
      out,
      image.width,
      image.height,
      ui.PixelFormat.rgba8888,
      done.complete,
    );
    return done.future;
  }))!;
}

Future<void> _writePng(WidgetTester tester, ui.Image image, String path) async {
  await tester.runAsync(() async {
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File(path);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(png!.buffer.asUint8List());
  });
}
