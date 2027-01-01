import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScanEyeIcon extends DrawIconBase {
  const ScanEyeIcon({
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
      ..moveTo(3, 7)
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(7, 3),
    Path()
      ..moveTo(17, 3)
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 7),
    Path()
      ..moveTo(21, 17)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(17, 21),
    Path()
      ..moveTo(7, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 17),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 1)),
    Path()
      ..moveTo(18.944, 12.33)
      ..arcToPoint(const Offset(18.944, 11.67),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(5.056, 11.67),
          radius: const Radius.circular(7.5), clockwise: false)
      ..arcToPoint(const Offset(5.056, 12.33),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(18.944, 12.33),
          radius: const Radius.circular(7.5), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pupil looks right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(1.3 * pulse, 0);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
