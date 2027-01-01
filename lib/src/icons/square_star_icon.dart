import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareStarIcon extends DrawIconBase {
  const SquareStarIcon({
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
      ..moveTo(11.035, 7.69)
      ..arcToPoint(const Offset(12.944, 7.714),
          radius: const Radius.circular(1))
      ..lineTo(13.681, 9.166)
      ..arcToPoint(const Offset(14.418, 9.701),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.052, 9.957)
      ..arcToPoint(const Offset(16.64, 11.763),
          radius: const Radius.circular(1))
      ..lineTo(15.468, 12.931)
      ..arcToPoint(const Offset(15.186, 13.797),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15.445, 15.41)
      ..arcToPoint(const Offset(13.904, 16.544),
          radius: const Radius.circular(1))
      ..lineTo(12.439, 15.794)
      ..arcToPoint(const Offset(11.527, 15.794),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10.062, 16.544)
      ..arcToPoint(const Offset(8.523, 15.411),
          radius: const Radius.circular(1))
      ..lineTo(8.781, 13.798)
      ..arcToPoint(const Offset(8.499, 12.932),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(7.343, 11.779)
      ..arcToPoint(const Offset(7.915, 9.957), radius: const Radius.circular(1))
      ..lineTo(9.548, 9.701)
      ..arcToPoint(const Offset(10.285, 9.166),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Star spins';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(1.26 * pulse);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
