import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SuperscriptIcon extends DrawIconBase {
  const SuperscriptIcon({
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
      ..moveTo(4, 19)
      ..lineTo(12, 11),
    Path()
      ..moveTo(12, 19)
      ..lineTo(4, 11),
    Path()
      ..moveTo(20, 12)
      ..lineTo(16, 12)
      ..cubicTo(16, 10.5, 16.442, 10, 17.5, 9.5)
      ..cubicTo(18.558, 9, 20, 8.334, 20, 7.002)
      ..cubicTo(20, 6.53, 19.83, 6.072, 19.516, 5.712)
      ..arcToPoint(const Offset(16.899, 5.276),
          radius: const Radius.circular(2.105), clockwise: false)
      ..cubicTo(16.479, 5.515, 16.161, 5.89, 16, 6.336),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Index dips';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 2.0 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
