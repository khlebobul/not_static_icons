import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScaleIcon extends DrawIconBase {
  const ScaleIcon({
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
      ..moveTo(12, 3)
      ..lineTo(12, 21),
    Path()
      ..moveTo(19, 8)
      ..lineTo(22, 16)
      ..arcToPoint(const Offset(16, 16), radius: const Radius.circular(5))
      ..close()
      ..lineTo(19, 7),
    Path()
      ..moveTo(3, 7)
      ..lineTo(4, 7)
      ..arcToPoint(const Offset(12, 5),
          radius: const Radius.circular(17), clockwise: false)
      ..arcToPoint(const Offset(20, 7),
          radius: const Radius.circular(17), clockwise: false)
      ..lineTo(21, 7),
    Path()
      ..moveTo(5, 8)
      ..lineTo(8, 16)
      ..arcToPoint(const Offset(2, 16), radius: const Radius.circular(5))
      ..close()
      ..lineTo(5, 7),
    Path()
      ..moveTo(7, 21)
      ..lineTo(17, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Balance tips';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12.0, 7.0);
    canvas.rotate(0.06 * wave);
    canvas.translate(-12.0, -7.0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
