import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MapPinXIcon extends DrawIconBase {
  const MapPinXIcon({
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
      ..moveTo(19.752, 11.901)
      ..arcToPoint(const Offset(20, 10),
          radius: const Radius.circular(7.8), clockwise: false)
      ..arcToPoint(const Offset(4, 10),
          radius: const Radius.circular(8), clockwise: false)
      ..cubicTo(4, 14.993, 9.539, 20.193, 11.399, 21.799)
      ..arcToPoint(const Offset(12.601, 21.799),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(12.691, 21.722),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 10), radius: 3)),
    Path()
      ..moveTo(21.5, 15.5)
      ..lineTo(16.5, 20.5),
    Path()
      ..moveTo(21.5, 20.5)
      ..lineTo(16.5, 15.5),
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
    canvas.translate(19, 18);
    canvas.rotate(0.52 * wave);
    canvas.translate(-19, -18);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
