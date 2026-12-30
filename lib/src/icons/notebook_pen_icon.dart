import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NotebookPenIcon extends DrawIconBase {
  const NotebookPenIcon({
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
      ..moveTo(13.4, 2)
      ..lineTo(6, 2)
      ..arcToPoint(const Offset(4, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 20)
      ..arcToPoint(const Offset(6, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 22)
      ..arcToPoint(const Offset(20, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 12.6),
    Path()
      ..moveTo(2, 6)
      ..lineTo(6, 6),
    Path()
      ..moveTo(2, 10)
      ..lineTo(6, 10),
    Path()
      ..moveTo(2, 14)
      ..lineTo(6, 14),
    Path()
      ..moveTo(2, 18)
      ..lineTo(6, 18),
    Path()
      ..moveTo(21.378, 5.626)
      ..arcToPoint(const Offset(18.374, 2.622),
          radius: const Radius.circular(1), largeArc: true, clockwise: false)
      ..lineTo(13.364, 7.634)
      ..arcToPoint(const Offset(12.858, 8.488),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.021, 11.358)
      ..arcToPoint(const Offset(12.641, 11.978),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(15.511, 11.141)
      ..arcToPoint(const Offset(16.365, 10.635),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pen traces a short stroke';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(-pulse, pulse);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
