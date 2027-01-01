import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SendHorizontalIcon extends DrawIconBase {
  const SendHorizontalIcon({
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
      ..moveTo(22, 12)
      ..lineTo(6, 12),
    Path()
      ..moveTo(3.1, 5.43)
      ..arcToPoint(const Offset(4.38, 4.08), radius: const Radius.circular(1))
      ..lineTo(21.38, 11.08)
      ..arcToPoint(const Offset(21.38, 12.92), radius: const Radius.circular(1))
      ..lineTo(4.38, 19.92)
      ..arcToPoint(const Offset(3.1, 18.57), radius: const Radius.circular(1))
      ..lineTo(5.6, 13.29)
      ..arcToPoint(const Offset(5.6, 10.71),
          radius: const Radius.circular(3), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plane flies right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(22.0, 12.0);
    canvas.scale(1 - 0.23 * pulse, 1);
    canvas.translate(-22.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
