import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailXIcon extends DrawIconBase {
  const MailXIcon({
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
      ..moveTo(22, 12.532)
      ..lineTo(22, 6)
      ..arcToPoint(const Offset(20, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.792, 20),
    Path()
      ..moveTo(22, 7)
      ..lineTo(13.009, 12.727)
      ..arcToPoint(const Offset(11, 12.727), radius: const Radius.circular(2))
      ..lineTo(2, 7),
    Path()
      ..moveTo(16.5, 16.5)
      ..lineTo(21.5, 21.5),
    Path()
      ..moveTo(21.5, 16.5)
      ..lineTo(16.5, 21.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cross rocks from side to side';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(19, 19);
    canvas.rotate(0.52 * wave);
    canvas.translate(-19, -19);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
