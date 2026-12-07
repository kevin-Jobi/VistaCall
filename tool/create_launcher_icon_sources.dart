import 'dart:io';

import 'package:image/image.dart' as img;

void main() {
  final sourceBytes = File('assets/images/logo1.png').readAsBytesSync();
  final source = img.decodePng(sourceBytes)!;

  var minX = source.width;
  var minY = source.height;
  var maxX = 0;
  var maxY = 0;
  for (var y = 0; y < source.height; y++) {
    for (var x = 0; x < source.width; x++) {
      if (source.getPixel(x, y).a > 0) {
        if (x < minX) minX = x;
        if (y < minY) minY = y;
        if (x > maxX) maxX = x;
        if (y > maxY) maxY = y;
      }
    }
  }

  final mark = img.copyCrop(
    source,
    x: minX,
    y: minY,
    width: maxX - minX + 1,
    height: maxY - minY + 1,
  );
  const canvasSize = 1024;
  const appIconMarkHeight = 700;
  const adaptiveMarkHeight = 660;
  final appIconMark = img.copyResize(
    mark,
    height: appIconMarkHeight,
    interpolation: img.Interpolation.average,
  );
  final adaptiveMark = img.copyResize(
    mark,
    height: adaptiveMarkHeight,
    interpolation: img.Interpolation.average,
  );

  final foreground = img.Image(
    width: canvasSize,
    height: canvasSize,
    numChannels: 4,
  );
  img.compositeImage(
    foreground,
    adaptiveMark,
    dstX: (canvasSize - adaptiveMark.width) ~/ 2,
    dstY: (canvasSize - adaptiveMark.height) ~/ 2,
  );
  File('assets/images/app_icon_foreground.png')
      .writeAsBytesSync(img.encodePng(foreground));

  final appIcon = img.Image(
    width: canvasSize,
    height: canvasSize,
    numChannels: 4,
  );
  img.fill(appIcon, color: img.ColorRgba8(255, 255, 255, 255));
  img.compositeImage(
    appIcon,
    appIconMark,
    dstX: (canvasSize - appIconMark.width) ~/ 2,
    dstY: (canvasSize - appIconMark.height) ~/ 2,
  );
  File('assets/images/app_icon.png').writeAsBytesSync(img.encodePng(appIcon));
}
