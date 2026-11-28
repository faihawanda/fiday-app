import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'theme.dart';

/// Mascot moods. The mascot has no eyes on purpose: emotion comes from the
/// mouth, cheeks, arms, body shape and small accents.
enum MascotMood { friendly, joy, watching, sly, upset, confused }

/// "Fi", the Fiday mascot. 2D sticker style, drawn in code (no image assets).
/// Static on purpose: no idle motion, only the mood changes the pose.
class Mascot extends StatelessWidget {
  const Mascot({super.key, this.mood = MascotMood.friendly, this.size = 96});
  final MascotMood mood;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      width: size,
      height: size * 1.2,
      child: CustomPaint(
        painter: _MascotPainter(mood: mood, skin: KlockPalette.of(context).mascot),
      ),
    ),
  );
}

class _MascotPainter extends CustomPainter {
  _MascotPainter({required this.mood, required this.skin});
  final MascotMood mood;
  final Color skin;

  static const _ink = Color(0xFF17161B);
  static const _halo = Color(0xFFFBE48A);
  static const _cheek = Color(0xD9FF9D80);
  static const _tongue = Color(0xFFFF7A8A);
  static const _green = Color(0xFF16CB4A);
  static const _blue = Color(0xFF178FFF);
  static const _purple = Color(0xFFFF9F2E);

  static final _body = Path()
        ..moveTo(50, 22)
        ..cubicTo(68, 22, 76, 28, 78, 44)
        ..cubicTo(80, 60, 86, 74, 84, 84)
        ..cubicTo(83, 90, 78, 90, 74, 90)
        ..lineTo(26, 90)
        ..cubicTo(22, 90, 17, 90, 16, 84)
        ..cubicTo(14, 74, 20, 60, 22, 44)
        ..cubicTo(24, 28, 32, 22, 50, 22)
        ..close();
  static final _legL = Path()
        ..moveTo(31, 86)
        ..lineTo(31, 101)
        ..cubicTo(22, 101, 17, 108, 23, 112)
        ..lineTo(43, 112)
        ..cubicTo(47, 112, 47, 106, 43, 102)
        ..lineTo(43, 86)
        ..close();
  static final _legR = Path()
        ..moveTo(57, 86)
        ..lineTo(57, 102)
        ..cubicTo(53, 106, 53, 112, 57, 112)
        ..lineTo(77, 112)
        ..cubicTo(83, 108, 78, 101, 69, 101)
        ..lineTo(69, 86)
        ..close();
    static final _tuft = <Path>[
    ];

  (double, double, double) _spec() => switch (mood) {
    MascotMood.friendly => (1.0, 1.0, 0.0),
    MascotMood.joy => (1.02, 1.02, -2.0),
    MascotMood.watching => (0.99, 1.01, 2.0),
    MascotMood.sly => (1.0, 1.0, 3.0),
    MascotMood.upset => (1.05, 0.92, 0.0),
    MascotMood.confused => (1.0, 1.0, -4.0),
  };

  List<(Path, Offset)> _arms() => switch (mood) {
      MascotMood.friendly => [
      (
        Path()
                  ..moveTo(24, 62)
                  ..cubicTo(12, 66, 10, 76, 15, 85),
        Offset(15, 85),
      ),
      (
        Path()
                  ..moveTo(76, 60)
                  ..cubicTo(90, 60, 95, 48, 91, 34),
        Offset(91, 34),
      ),
      ],
      MascotMood.joy => [
      (
        Path()
                  ..moveTo(24, 58)
                  ..cubicTo(10, 54, 8, 42, 12, 30),
        Offset(12, 30),
      ),
      (
        Path()
                  ..moveTo(76, 58)
                  ..cubicTo(90, 54, 92, 42, 88, 30),
        Offset(88, 30),
      ),
      ],
      MascotMood.watching => [
      (
        Path()
                  ..moveTo(24, 62)
                  ..cubicTo(12, 66, 10, 76, 15, 85),
        Offset(15, 85),
      ),
      (
        Path()
                  ..moveTo(76, 62)
                  ..cubicTo(88, 66, 90, 76, 85, 85),
        Offset(85, 85),
      ),
      ],
      MascotMood.sly => [
      (
        Path()
                  ..moveTo(24, 62)
                  ..cubicTo(12, 66, 10, 76, 15, 85),
        Offset(15, 85),
      ),
      (
        Path()
                  ..moveTo(76, 60)
                  ..cubicTo(92, 62, 92, 76, 80, 76),
        Offset(80, 76),
      ),
      ],
      MascotMood.upset => [
      (
        Path()
                  ..moveTo(24, 64)
                  ..cubicTo(17, 72, 17, 80, 20, 89),
        Offset(20, 89),
      ),
      (
        Path()
                  ..moveTo(76, 64)
                  ..cubicTo(83, 72, 83, 80, 80, 89),
        Offset(80, 89),
      ),
      ],
      MascotMood.confused => [
      (
        Path()
                  ..moveTo(24, 62)
                  ..cubicTo(12, 66, 10, 76, 15, 85),
        Offset(15, 85),
      ),
      (
        Path()
                  ..moveTo(76, 58)
                  ..cubicTo(92, 52, 90, 34, 74, 27),
        Offset(74, 27),
      ),
      ],
  };

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100);
    final (sx, sy, rot) = _spec();
    canvas.save();
    canvas.translate(50, 112);
    canvas.rotate(rot * math.pi / 180);
    canvas.scale(sx, sy);
    canvas.translate(-50, -112);

    final arms = _arms();

    // ground shadow
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(50, 114), width: 74, height: 8),
      Paint()..color = _ink,
    );

    // sticker halo
    final haloFill = Paint()..color = _halo;
    final haloLine = Paint()
      ..color = _halo
      ..style = PaintingStyle.stroke
      ..strokeWidth = 16
      ..strokeJoin = StrokeJoin.round;
    for (final shape in [_legL, _legR, _body]) {
      canvas.drawPath(shape, haloFill);
      canvas.drawPath(shape, haloLine);
    }
    for (final (arm, hand) in arms) {
      canvas.drawPath(
        arm,
        Paint()
          ..color = _halo
          ..style = PaintingStyle.stroke
          ..strokeWidth = 26
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
      canvas.drawCircle(hand, 14.5, haloFill);
    }

    // legs
    for (final leg in [_legL, _legR]) {
      _outlined(canvas, leg, 4);
    }

    // arms + hands (drawn before the body so they tuck behind it)
    for (final (arm, hand) in arms) {
      canvas.drawPath(
        arm,
        Paint()
          ..color = _ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 12
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
      canvas.drawPath(
        arm,
        Paint()
          ..color = skin
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
      canvas.drawCircle(hand, 7.5, Paint()..color = skin);
      canvas.drawCircle(
        hand,
        7.5,
        Paint()
          ..color = _ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.6,
      );
    }

    // body + tuft
    _outlined(canvas, _body, 4);
    for (final t in _tuft) {
      _stroke(canvas, t, 3.5, _ink);
    }

    switch (mood) {
      case MascotMood.friendly:
        _friendly(canvas);
      case MascotMood.joy:
        _joy(canvas);
      case MascotMood.watching:
        _watching(canvas);
      case MascotMood.sly:
        _sly(canvas);
      case MascotMood.upset:
        _upset(canvas);
      case MascotMood.confused:
        _confused(canvas);
    }
    canvas.restore();
  }

  void _outlined(Canvas c, Path path, double width) {
    c.drawPath(path, Paint()..color = skin);
    c.drawPath(
      path,
      Paint()
        ..color = _ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeJoin = StrokeJoin.round,
    );
  }

  void _dot(Canvas c, double x, double y, double r, Color color) =>
      c.drawCircle(Offset(x, y), r, Paint()..color = color);

  void _fill(Canvas c, Path path, Color color, {bool outline = false}) {
    c.drawPath(path, Paint()..color = color);
    if (outline) {
      c.drawPath(
        path,
        Paint()
          ..color = _ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  void _stroke(Canvas c, Path path, double width, Color color) => c.drawPath(
    path,
    Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color,
  );

  void _friendly(Canvas c) {
    _dot(c, 34, 66, 4.5, _cheek);
    _dot(c, 66, 66, 4.5, _cheek);
    _stroke(
      c,
      Path()
              ..moveTo(42, 65)
              ..cubicTo(46, 71, 54, 71, 58, 65),
      3.6,
      _ink,
    );
  }

  void _joy(Canvas c) {
    _dot(c, 33, 65, 4.5, _cheek);
    _dot(c, 67, 65, 4.5, _cheek);
    _fill(
      c,
      Path()
              ..moveTo(40, 62)
              ..cubicTo(45, 64, 55, 64, 60, 62)
              ..cubicTo(60, 76, 40, 76, 40, 62)
              ..close(),
      _ink,
    );
    _fill(
      c,
      Path()
              ..moveTo(45, 72)
              ..cubicTo(48, 68, 52, 68, 55, 72)
              ..cubicTo(52, 75, 48, 75, 45, 72)
              ..close(),
      _tongue,
    );
    _fill(
      c,
      Path()
              ..moveTo(28, 6)
              ..quadraticBezierTo(28, 12, 34, 12)
              ..quadraticBezierTo(28, 12, 28, 18)
              ..quadraticBezierTo(28, 12, 22, 12)
              ..quadraticBezierTo(28, 12, 28, 6)
              ..close(),
      _green,
    );
    _fill(
      c,
      Path()
              ..moveTo(72, 2)
              ..quadraticBezierTo(72, 9, 79, 9)
              ..quadraticBezierTo(72, 9, 72, 16)
              ..quadraticBezierTo(72, 9, 65, 9)
              ..quadraticBezierTo(72, 9, 72, 2)
              ..close(),
      _blue,
    );
    _fill(
      c,
      Path()
              ..moveTo(50, -2)
              ..quadraticBezierTo(50, 2, 54, 2)
              ..quadraticBezierTo(50, 2, 50, 6)
              ..quadraticBezierTo(50, 2, 46, 2)
              ..quadraticBezierTo(50, 2, 50, -2)
              ..close(),
      _purple,
    );
  }

  void _watching(Canvas c) {
    _dot(c, 34, 66, 4.2, _cheek);
    _dot(c, 66, 66, 4.2, _cheek);
    _dot(c, 50, 69, 3.6, _ink);
  }

  void _sly(Canvas c) {
    _dot(c, 34, 66, 4.5, _cheek);
    _dot(c, 66, 66, 4.5, _cheek);
    _stroke(
      c,
      Path()
              ..moveTo(41, 68)
              ..cubicTo(48, 73, 57, 72, 62, 64),
      3.6,
      _ink,
    );
  }

  void _upset(Canvas c) {
    _dot(c, 34, 68, 4, _cheek);
    _dot(c, 66, 68, 4, _cheek);
    _stroke(
      c,
      Path()
              ..moveTo(42, 72)
              ..cubicTo(46, 65, 54, 65, 58, 72),
      3.6,
      _ink,
    );
    _fill(
      c,
      Path()
              ..moveTo(72, 30)
              ..cubicTo(76, 37, 79, 40, 79, 44)
              ..cubicTo(79, 50, 65, 50, 65, 44)
              ..cubicTo(65, 40, 68, 37, 72, 30)
              ..close(),
      _blue, outline: true,
    );
  }

  void _confused(Canvas c) {
    _dot(c, 34, 67, 4.2, _cheek);
    _dot(c, 66, 67, 4.2, _cheek);
    _stroke(
      c,
      Path()
              ..moveTo(40, 69)
              ..cubicTo(44, 63, 48, 75, 52, 69)
              ..cubicTo(55, 65, 58, 67, 60, 65),
      3.4,
      _ink,
    );
    _stroke(
      c,
      Path()
              ..moveTo(14, 16)
              ..cubicTo(14, 6, 28, 6, 28, 14)
              ..cubicTo(28, 20, 21, 21, 21, 28),
      4.5,
      _purple,
    );
    _dot(c, 21, 35, 2.8, _purple);
  }

  @override
  bool shouldRepaint(covariant _MascotPainter old) =>
      old.mood != mood || old.skin != skin;
}
