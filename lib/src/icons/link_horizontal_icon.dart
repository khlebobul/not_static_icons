import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LinkHorizontalIcon extends DrawIconBase {
  const LinkHorizontalIcon({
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
      ..moveTo(9, 17)
      ..lineTo(7, 17)
      ..arcToPoint(const Offset(7, 7), radius: const Radius.circular(5))
      ..lineTo(9, 7),
    Path()
      ..moveTo(15, 7)
      ..lineTo(17, 7)
      ..arcToPoint(const Offset(17, 17),
          radius: const Radius.circular(5), largeArc: true)
      ..lineTo(15, 17),
    Path()
      ..moveTo(8, 12)
      ..lineTo(16, 12),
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
    canvas.translate(1.8 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(-1.8 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
