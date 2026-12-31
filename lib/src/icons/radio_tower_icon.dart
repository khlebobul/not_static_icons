import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RadioTowerIcon extends DrawIconBase {
  const RadioTowerIcon({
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
      ..moveTo(4.9, 16.1)
      ..cubicTo(1, 12.2, 1, 5.8, 4.9, 1.9),
    Path()
      ..moveTo(7.8, 4.7)
      ..arcToPoint(const Offset(7, 12.2),
          radius: const Radius.circular(6.14), clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 9), radius: 2)),
    Path()
      ..moveTo(16.2, 4.8)
      ..cubicTo(18.2, 6.8, 18.46, 9.91, 17, 12.27),
    Path()
      ..moveTo(19.1, 1.9)
      ..arcToPoint(const Offset(19.1, 16), radius: const Radius.circular(9.96)),
    Path()
      ..moveTo(9.5, 18)
      ..lineTo(14.5, 18),
    Path()
      ..moveTo(8, 22)
      ..lineTo(12, 11)
      ..lineTo(16, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Signal waves pulse';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(12, 9);
    canvas.scale(1 - 0.22 * pulse);
    canvas.translate(-12, -9);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
