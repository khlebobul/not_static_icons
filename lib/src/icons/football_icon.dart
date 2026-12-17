import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class FootballIcon extends DrawIconBase {
  const FootballIcon({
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
      ..moveTo(12, 7.055)
      ..lineTo(7.297, 10.472)
      ..lineTo(4.392, 9.528),
    Path()
      ..moveTo(15.651, 21.312)
      ..lineTo(16.702, 18.472)
      ..lineTo(14.907, 16.001)
      ..lineTo(16.704, 10.471)
      ..lineTo(12, 7.056)
      ..lineTo(12, 4),
    Path()
      ..moveTo(16.702, 18.472)
      ..lineTo(19.728, 18.35),
    Path()
      ..moveTo(16.704, 10.472)
      ..lineTo(19.609, 9.528)
      ..lineTo(20.428, 6.613),
    Path()
      ..moveTo(19.609, 9.528)
      ..lineTo(21.985, 11.405),
    Path()
      ..moveTo(3.573, 6.612)
      ..lineTo(4.392, 9.528)
      ..lineTo(2.016, 11.405),
    Path()
      ..moveTo(7.297, 10.472)
      ..lineTo(9.094, 16)
      ..lineTo(14.907, 16),
    Path()
      ..moveTo(8.35, 21.312)
      ..lineTo(7.298, 18.472)
      ..lineTo(4.272, 18.35),
    Path()
      ..moveTo(9.094, 16)
      ..lineTo(7.298, 18.472),
    Path()
      ..moveTo(9.48, 2.32)
      ..lineTo(12, 4)
      ..lineTo(14.52, 2.32),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Football rolls back and forth';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(2.1 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
