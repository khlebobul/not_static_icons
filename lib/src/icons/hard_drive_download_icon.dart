import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HardDriveDownloadIcon extends DrawIconBase {
  const HardDriveDownloadIcon({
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
      ..moveTo(10, 18)
      ..lineTo(10.01, 18),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 10),
    Path()
      ..moveTo(15, 7)
      ..lineTo(12, 10)
      ..lineTo(9, 7),
    Path()
      ..moveTo(6, 18)
      ..lineTo(6.01, 18),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 14, 20, 8), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow drops toward the drive';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(0, 2.5 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
