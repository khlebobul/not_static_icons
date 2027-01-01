import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ServerPlusIcon extends DrawIconBase {
  const ServerPlusIcon({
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
      ..moveTo(12.5, 10)
      ..lineTo(4, 10)
      ..arcToPoint(const Offset(2, 8), radius: const Radius.circular(2))
      ..lineTo(2, 4)
      ..arcToPoint(const Offset(4, 2), radius: const Radius.circular(2))
      ..lineTo(20, 2)
      ..arcToPoint(const Offset(22, 4), radius: const Radius.circular(2))
      ..lineTo(22, 6),
    Path()
      ..moveTo(16, 12)
      ..lineTo(22, 12),
    Path()
      ..moveTo(19, 9)
      ..lineTo(19, 15),
    Path()
      ..moveTo(22, 18)
      ..lineTo(22, 20)
      ..arcToPoint(const Offset(20, 22), radius: const Radius.circular(2))
      ..lineTo(4, 22)
      ..arcToPoint(const Offset(2, 20), radius: const Radius.circular(2))
      ..lineTo(2, 16)
      ..arcToPoint(const Offset(4, 14), radius: const Radius.circular(2))
      ..lineTo(12.5, 14),
    Path()
      ..moveTo(6, 18)
      ..lineTo(6.01, 18),
    Path()
      ..moveTo(6, 6)
      ..lineTo(6.01, 6),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(19.0, 12.0);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-19.0, -12.0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
