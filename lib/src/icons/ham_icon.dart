import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HamIcon extends DrawIconBase {
  const HamIcon({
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
      ..moveTo(13.144, 21.144)
      ..arcToPoint(const Offset(2.856, 10.856),
          radius: const Radius.elliptical(7.274, 10.445),
          rotation: 45,
          largeArc: true,
          clockwise: false),
    Path()
      ..moveTo(13.144, 21.144)
      ..arcToPoint(const Offset(2.856, 10.856),
          radius: const Radius.elliptical(7.274, 4.365),
          rotation: 45,
          clockwise: false)
      ..arcToPoint(const Offset(13.144, 21.144),
          radius: const Radius.elliptical(7.274, 4.365),
          rotation: 45,
          clockwise: false),
    Path()
      ..moveTo(16.565, 10.435)
      ..lineTo(18.6, 8.4)
      ..arcToPoint(const Offset(20.25, 3.75),
          radius: const Radius.circular(2.501),
          largeArc: true,
          clockwise: false)
      ..arcToPoint(const Offset(15.59, 5.41),
          radius: const Radius.circular(2.5), largeArc: true, clockwise: false)
      ..lineTo(13.566, 7.435),
    Path()
      ..moveTo(8.5, 16.5)
      ..lineTo(7.5, 15.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ham swings from the bone';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(18, 6);
    canvas.rotate(.055 * wave);
    canvas.translate(-18, -6);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
