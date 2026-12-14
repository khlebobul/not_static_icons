import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class EighthNotesIcon extends DrawIconBase {
  const EighthNotesIcon({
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
      ..moveTo(21, 16)
      ..lineTo(21, 3)
      ..arcToPoint(const Offset(19.72, 2.04),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9.72, 4.957)
      ..arcToPoint(const Offset(9, 5.917),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 19),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 16), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(6, 19), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Music notes bob together';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, pulse * 0.45);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
