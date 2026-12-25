import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LollipopIcon extends DrawIconBase {
  const LollipopIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(11, 11), radius: 8)),
    Path()
      ..moveTo(21, 21)
      ..lineTo(16.7, 16.7),
    Path()
      ..moveTo(11, 11)
      ..arcToPoint(const Offset(15, 11),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(7, 11),
          radius: const Radius.circular(4), clockwise: false)
      ..arcToPoint(const Offset(19, 11),
          radius: const Radius.circular(6), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Candy spiral spins on the stick';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(11, 11);
    canvas.rotate(3.14 * pulse);
    canvas.translate(-11, -11);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
