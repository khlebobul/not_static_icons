import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class AppWindowXIcon extends DrawIconBase {
  const AppWindowXIcon({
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
      ..moveTo(12.5, 20)
      ..lineTo(4, 20)
      ..arcToPoint(const Offset(2, 18), radius: const Radius.circular(2))
      ..lineTo(2, 6)
      ..arcToPoint(const Offset(4, 4), radius: const Radius.circular(2))
      ..lineTo(20, 4)
      ..arcToPoint(const Offset(22, 6), radius: const Radius.circular(2))
      ..lineTo(22, 10.5),
    Path()
      ..moveTo(14, 4)
      ..lineTo(14, 8),
    Path()
      ..moveTo(16.5, 14.5)
      ..lineTo(21.5, 19.5),
    Path()
      ..moveTo(18, 4)
      ..lineTo(18, 8),
    Path()
      ..moveTo(2, 8)
      ..lineTo(22, 8),
    Path()
      ..moveTo(21.5, 14.5)
      ..lineTo(16.5, 19.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Close button twists';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(19, 17);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-19, -17);
    canvas.translate(19, 17);
    canvas.scale(1 - .22 * pulse);
    canvas.translate(-19, -17);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
