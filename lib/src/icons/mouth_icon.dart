import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MouthIcon extends DrawIconBase {
  const MouthIcon({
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
      ..moveTo(2, 12)
      ..arcToPoint(const Offset(22, 12),
          radius: const Radius.circular(50.5), clockwise: false)
      ..arcToPoint(const Offset(21, 11),
          radius: const Radius.circular(1), clockwise: false),
    Path()
      ..moveTo(2.457, 11.159)
      ..arcToPoint(const Offset(2.15, 12.528),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(21.85, 12.528),
          radius: const Radius.circular(11.59), clockwise: false)
      ..arcToPoint(const Offset(21.542, 11.16),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(19.116, 9.592, 17.892, 8.876, 16.063, 7.516)
      ..arcToPoint(const Offset(12.69, 7.724),
          radius: const Radius.circular(2.6), clockwise: false)
      ..arcToPoint(const Offset(11.31, 7.724), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(7.937, 7.516),
          radius: const Radius.circular(2.62), clockwise: false)
      ..cubicTo(6.107, 8.876, 4.884, 9.592, 2.457, 11.159),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lips part around the center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1, 1 + .38 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
