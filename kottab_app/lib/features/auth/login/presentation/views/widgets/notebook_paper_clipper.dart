import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class NotebookPaperClipper extends CustomClipper<Path> {
  final double radius;
  final double holeRadiusX;
  final double holeRadiusY;
  final double holeOffsetFromRight;

  /// Node centers as fractions (0..1) of the wire image height.
  final List<double> centerFractions;

  /// Displayed height of the wire image (px). It is centered vertically in the card.
  final double wireHeight;

  /// Moves all holes down (+) / up (-), in px.
  final double verticalShift;

  NotebookPaperClipper({
    required this.centerFractions,
    required this.wireHeight,
    this.radius = 40.0,
    this.holeRadiusX = 6.0,
    this.holeRadiusY = 14.0,
    this.holeOffsetFromRight = 22.0,
    this.verticalShift = 0.0,
  });

  @override
  Path getClip(Size size) {
    final paperPath = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(radius),
        ),
      );

    final holesPath = Path();
    final centerX = size.width - holeOffsetFromRight;
    final wireTop = (size.height - wireHeight) / 2 + verticalShift;
    final cornerRadius =
        holeRadiusX < holeRadiusY ? holeRadiusX : holeRadiusY;

    for (final f in centerFractions) {
      holesPath.addRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(centerX, wireTop + f * wireHeight),
            width: holeRadiusX * 2,
            height: holeRadiusY * 2,
          ),
          Radius.circular(cornerRadius),
        ),
      );
    }

    return Path.combine(PathOperation.difference, paperPath, holesPath);
  }

  @override
  bool shouldReclip(covariant NotebookPaperClipper old) =>
      old.radius != radius ||
      old.holeRadiusX != holeRadiusX ||
      old.holeRadiusY != holeRadiusY ||
      old.holeOffsetFromRight != holeOffsetFromRight ||
      old.wireHeight != wireHeight ||
      old.verticalShift != verticalShift ||
      !listEquals(old.centerFractions, centerFractions);
}