import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LettersIcon extends DrawIconBase {
  const LettersIcon({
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
      ..moveTo(15, 8)
      ..lineTo(9, 8),
    Path()
      ..moveTo(21, 15.354)
      ..arcToPoint(const Offset(21, 20.646),
          radius: const Radius.circular(4), largeArc: true, clockwise: false),
    Path()
      ..moveTo(3, 18)
      ..lineTo(7, 18)
      ..arcToPoint(const Offset(7, 22), radius: const Radius.circular(2))
      ..lineTo(3.5, 22)
      ..arcToPoint(const Offset(3, 21.5), radius: const Radius.circular(0.5))
      ..lineTo(3, 14.5)
      ..arcToPoint(const Offset(3.5, 14), radius: const Radius.circular(0.5))
      ..lineTo(6, 14)
      ..arcToPoint(const Offset(6, 18), radius: const Radius.circular(2)),
    Path()
      ..moveTo(8, 10)
      ..lineTo(11.453, 2.352)
      ..arcToPoint(const Offset(12.547, 2.352),
          radius: const Radius.circular(0.6))
      ..lineTo(16, 10),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Upper character tilts above the pair';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 6);
    canvas.skew(-0.4 * pulse, 0);
    canvas.translate(0, -6);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
