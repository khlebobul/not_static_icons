import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BaconIcon extends DrawIconBase {
  const BaconIcon({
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
      ..moveTo(2.795, 16.804)
      ..cubicTo(2.006, 16.014, 1.705, 14.786, 2.353, 13.876)
      ..cubicTo(4.286, 11.163, 6.767, 12.826, 8.498, 8.498)
      ..cubicTo(10.366, 3.828, 13.106, 6.132, 15.09, 2.391)
      ..cubicTo(15.308, 1.979, 15.87, 1.861, 16.2, 2.191)
      ..lineTo(21.205, 7.196)
      ..cubicTo(21.994, 7.986, 22.295, 9.214, 21.647, 10.124)
      ..cubicTo(19.714, 12.837, 17.233, 11.174, 15.502, 15.502)
      ..cubicTo(13.634, 20.172, 10.894, 17.868, 8.911, 21.609)
      ..cubicTo(8.691, 22.021, 8.131, 22.139, 7.801, 21.809)
      ..close(),
    Path()
      ..moveTo(4.5, 18.5)
      ..cubicTo(6.5, 13.5, 9.5, 16.5, 11.5, 11.5)
      ..cubicTo(13.5, 6.5, 16.5, 9.5, 18.5, 4.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bacon strip sizzles';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(pulse * 0.075);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
