import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PencilOffIcon extends DrawIconBase {
  const PencilOffIcon({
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
      ..moveTo(10, 10)
      ..lineTo(3.843, 16.162)
      ..arcToPoint(const Offset(3.343, 16.995),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2.021, 21.355)
      ..arcToPoint(const Offset(2.643, 21.979),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(7.001, 20.656)
      ..arcToPoint(const Offset(7.831, 20.156),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14, 13.982),
    Path()
      ..moveTo(12.829, 7.172)
      ..lineTo(17.188, 2.826)
      ..arcToPoint(const Offset(21.174, 6.812),
          radius: const Radius.circular(1), largeArc: true)
      ..lineTo(16.821, 11.165),
    Path()
      ..moveTo(15, 5)
      ..lineTo(19, 9),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
