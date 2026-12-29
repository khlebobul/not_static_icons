import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MedalIcon extends DrawIconBase {
  const MedalIcon({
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
      ..moveTo(7.21, 15)
      ..lineTo(2.66, 7.14)
      ..arcToPoint(const Offset(2.79, 4.94), radius: const Radius.circular(2))
      ..lineTo(4.4, 2.8)
      ..arcToPoint(const Offset(6, 2), radius: const Radius.circular(2))
      ..lineTo(18, 2)
      ..arcToPoint(const Offset(19.6, 2.8), radius: const Radius.circular(2))
      ..lineTo(21.2, 4.94)
      ..arcToPoint(const Offset(21.34, 7.14), radius: const Radius.circular(2))
      ..lineTo(16.79, 15),
    Path()
      ..moveTo(11, 12)
      ..lineTo(5.12, 2.2),
    Path()
      ..moveTo(13, 12)
      ..lineTo(18.88, 2.2),
    Path()
      ..moveTo(8, 7)
      ..lineTo(16, 7),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 17), radius: 5)),
    Path()
      ..moveTo(12, 18)
      ..lineTo(12, 16)
      ..lineTo(11.5, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Medal swings on its ribbon';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.35 * wave);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
