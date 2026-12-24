import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImportIcon extends DrawIconBase {
  const ImportIcon({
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
      ..moveTo(12, 3)
      ..lineTo(12, 15),
    Path()
      ..moveTo(8, 11)
      ..lineTo(12, 15)
      ..lineTo(16, 11),
    Path()
      ..moveTo(8, 5)
      ..lineTo(4, 5)
      ..arcToPoint(const Offset(2, 7),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 17)
      ..arcToPoint(const Offset(4, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 19)
      ..arcToPoint(const Offset(22, 17),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 7)
      ..arcToPoint(const Offset(20, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow drops into the tray';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 2 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
