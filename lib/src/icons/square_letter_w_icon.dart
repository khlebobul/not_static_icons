import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareLetterWIcon extends DrawIconBase {
  const SquareLetterWIcon({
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
      ..moveTo(16, 8)
      ..lineTo(14.409, 15.598)
      ..arcToPoint(const Offset(13.439, 15.636),
          radius: const Radius.circular(0.497))
      ..lineTo(12.479, 12.36)
      ..arcToPoint(const Offset(11.52, 12.36),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(10.56, 15.636)
      ..arcToPoint(const Offset(9.591, 15.598),
          radius: const Radius.circular(0.496))
      ..lineTo(8, 8),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter W tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(-0.19 * pulse, 0);
    canvas.translate(0, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
