import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RadioIcon extends DrawIconBase {
  const RadioIcon({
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
      ..moveTo(16.247, 7.761)
      ..arcToPoint(const Offset(16.247, 16.239),
          radius: const Radius.circular(6)),
    Path()
      ..moveTo(19.075, 4.933)
      ..arcToPoint(const Offset(19.075, 19.067),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(4.925, 19.067)
      ..arcToPoint(const Offset(4.925, 4.933),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(7.753, 16.239)
      ..arcToPoint(const Offset(7.753, 7.761),
          radius: const Radius.circular(6)),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Waves move toward the center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.2 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
