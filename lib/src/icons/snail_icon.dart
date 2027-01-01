import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SnailIcon extends DrawIconBase {
  const SnailIcon({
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
      ..moveTo(2, 13)
      ..arcToPoint(const Offset(14, 13),
          radius: const Radius.circular(6), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(6, 13),
          radius: const Radius.circular(4), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(10, 13),
          radius: const Radius.circular(2), clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(10, 13), radius: 8)),
    Path()
      ..moveTo(2, 21)
      ..lineTo(14, 21)
      ..cubicTo(18.4, 21, 22, 17.4, 22, 13)
      ..lineTo(22, 7)
      ..arcToPoint(const Offset(18, 7),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(18, 13),
    Path()
      ..moveTo(18, 3)
      ..lineTo(19.1, 5.2),
    Path()
      ..moveTo(22, 3)
      ..lineTo(20.9, 5.2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Shell spiral turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(10.0, 13.0);
    canvas.rotate(0.8 * pulse);
    canvas.translate(-10.0, -13.0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
