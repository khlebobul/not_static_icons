import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LinkIcon extends DrawIconBase {
  const LinkIcon({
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
      ..moveTo(11, 6)
      ..lineTo(12.5, 4.5)
      ..arcToPoint(const Offset(20.915, 8.01), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(19.5, 11.5), radius: const Radius.circular(5))
      ..lineTo(18, 13),
    Path()
      ..moveTo(13, 18)
      ..lineTo(11.5, 19.5)
      ..arcToPoint(const Offset(3.085, 15.99), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(4.5, 12.5), radius: const Radius.circular(5))
      ..lineTo(6, 11),
    Path()
      ..moveTo(9, 15)
      ..lineTo(15, 9),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Links pull together';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(-1.5 * pulse, 1.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(1.5 * pulse, -1.5 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
