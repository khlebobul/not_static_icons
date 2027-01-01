import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareLibraryIcon extends DrawIconBase {
  const SquareLibraryIcon({
    super.key,
    super.size,
    super.color,
    super.hoverColor,
    super.animationDuration,
    super.strokeWidth,
    super.reverseOnExit,
    super.enableTouchInteraction,
    super.infiniteLoop,
    super.onTap,
    super.interactive,
    super.controller,
  });

  static final _paths = <Path>[
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
    Path()
      ..moveTo(7, 7)
      ..lineTo(7, 17),
    Path()
      ..moveTo(11, 7)
      ..lineTo(11, 17),
    Path()
      ..moveTo(15, 7)
      ..lineTo(17, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Book tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(15.0, 7.0);
    canvas.rotate(0.18 * wave);
    canvas.translate(-15.0, -7.0);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
