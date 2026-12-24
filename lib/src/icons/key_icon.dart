import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class KeyIcon extends DrawIconBase {
  const KeyIcon({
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
      ..moveTo(2, 21)
      ..lineTo(11.6, 11.4),
    Path()
      ..moveTo(7.5, 15.5)
      ..lineTo(9.8, 17.8)
      ..arcToPoint(const Offset(9.8, 19.2), radius: const Radius.circular(1))
      ..lineTo(7.7, 21.3)
      ..arcToPoint(const Offset(6.3, 21.3), radius: const Radius.circular(1))
      ..lineTo(4, 19),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(15.5, 7.5), radius: 5.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Key slides into the lock';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(1.3 * pulse, -0.3 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
