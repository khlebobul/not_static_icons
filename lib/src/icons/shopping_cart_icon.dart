import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShoppingCartIcon extends DrawIconBase {
  const ShoppingCartIcon({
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
      ..moveTo(2.05, 2.05)
      ..lineTo(3.149, 2.022)
      ..arcToPoint(const Offset(4.157, 2.837), radius: const Radius.circular(1))
      ..lineTo(6.847, 17.184)
      ..arcToPoint(const Offset(7.83, 18),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 18),
    Path()
      ..moveTo(4.563, 5)
      ..lineTo(20.998, 5)
      ..arcToPoint(const Offset(21.979, 6.204),
          radius: const Radius.circular(1))
      ..lineTo(20.953, 12.43)
      ..arcToPoint(const Offset(18.962, 14), radius: const Radius.circular(2))
      ..lineTo(6.25, 14),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 20), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(8, 20), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cart rolls forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(22.0, 12.0);
    canvas.scale(1 - 0.14 * pulse, 1);
    canvas.translate(-22.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
