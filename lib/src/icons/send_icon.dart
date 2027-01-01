import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SendIcon extends DrawIconBase {
  const SendIcon({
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
      ..moveTo(10.03, 15.76)
      ..arcToPoint(const Offset(8.23, 13.96),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(2.52, 11.88)
      ..arcToPoint(const Offset(2.62, 10.08), radius: const Radius.circular(1))
      ..lineTo(19.62, 3.08)
      ..arcToPoint(const Offset(20.92, 4.38), radius: const Radius.circular(1))
      ..lineTo(13.92, 21.38)
      ..arcToPoint(const Offset(12.06, 21.34), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(20.7, 3.3)
      ..lineTo(9.34, 14.66),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plane flies diagonally';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(21.0, 3.0);
    canvas.scale(1 - 0.16 * pulse);
    canvas.translate(-21.0, -3.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
