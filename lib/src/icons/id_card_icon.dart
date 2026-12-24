import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class IdCardIcon extends DrawIconBase {
  const IdCardIcon({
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
      ..moveTo(13, 19)
      ..arcToPoint(const Offset(5, 19),
          radius: const Radius.circular(4), clockwise: false),
    Path()
      ..moveTo(16, 10)
      ..lineTo(18, 10),
    Path()
      ..moveTo(16, 14)
      ..lineTo(18, 14),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 12), radius: 3)),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 5, 20, 14), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Text lines slide in opposite directions';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(1 * wave, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(-1 * wave, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
