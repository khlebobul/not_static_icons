import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class InboxIcon extends DrawIconBase {
  const InboxIcon({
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
      ..lineTo(16, 12)
      ..lineTo(14, 15)
      ..lineTo(10, 15)
      ..lineTo(8, 12)
      ..lineTo(2, 12),
    Path()
      ..moveTo(5.45, 5.11)
      ..lineTo(2, 12)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 20)
      ..arcToPoint(const Offset(22, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 12)
      ..lineTo(18.55, 5.11)
      ..arcToPoint(const Offset(16.76, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7.24, 4)
      ..arcToPoint(const Offset(5.45, 5.11),
          radius: const Radius.circular(2), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Tray dips as it receives mail';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 1.8 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
