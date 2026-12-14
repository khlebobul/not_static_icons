import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ClefAltoIcon extends DrawIconBase {
  const ClefAltoIcon({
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
      ..moveTo(10, 4)
      ..lineTo(10, 20),
    Path()
      ..moveTo(14, 4.764)
      ..arcToPoint(const Offset(13.848, 9.091),
          radius: const Radius.circular(3), largeArc: true)
      ..arcToPoint(const Offset(10, 12), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(13.848, 14.909),
          radius: const Radius.circular(4))
      ..arcToPoint(const Offset(14, 19.236),
          radius: const Radius.circular(3), largeArc: true),
    Path()
      ..moveTo(6, 4)
      ..lineTo(6, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Clef sways in place';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(10, 12);
    canvas.rotate(pulse * 0.12);
    canvas.translate(-10, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
