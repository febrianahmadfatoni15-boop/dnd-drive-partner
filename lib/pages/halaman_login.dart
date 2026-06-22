import 'dart:math' as math;

import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static const orange = Color(0xFF006C67);
  static const accent = Color(0xFF34BFA3);
  static const ink = Color(0xFF172B35);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height = constraints.maxHeight;
                final isShort = height < 760;
                final horizontalPadding = width < 430 ? 44.0 : 72.0;
                final topGap = isShort ? 38.0 : height * 0.18;
                final brandButtonGap = isShort ? 34.0 : 72.0;
                final dividerGap = isShort ? 24.0 : 44.0;
                final registerGap = isShort ? 22.0 : 42.0;
                final versionGap = isShort ? 32.0 : height * 0.08;

                return SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: topGap),
                        DriverLoginBrand(compact: isShort),
                        SizedBox(height: brandButtonGap),
                        SizedBox(
                          width: double.infinity,
                          height: isShort ? 72 : 96,
                          child: FilledButton(
                            onPressed: () {
                              Navigator.of(context).pushNamed('/account-login');
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: orange,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                              textStyle: TextStyle(
                                fontSize: isShort ? 24 : 30,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            child: const Text('Masuk'),
                          ),
                        ),
                        SizedBox(height: dividerGap),
                        Container(height: 1, color: const Color(0xFFDDE5E7)),
                        SizedBox(height: registerGap),
                        Text(
                          'Gabung sebagai partner perjalanan DND?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isShort ? 21 : 26,
                            color: const Color(0xFF52646B),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: isShort ? 12 : 32),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed('/register');
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: orange,
                            textStyle: TextStyle(
                              fontSize: isShort ? 21 : 26,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          child: const Text('Buat akun partner'),
                        ),
                        SizedBox(height: versionGap),
                        Text(
                          'DND Drive Partner v1.0',
                          style: TextStyle(
                            fontSize: isShort ? 16 : 20,
                            color: const Color(0xFF8A8A8A),
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class DriverLoginBrand extends StatelessWidget {
  const DriverLoginBrand({this.compact = false, super.key});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final logoWidth = compact ? 250.0 : 330.0;
    final logoHeight = compact ? 167.0 : 220.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: logoWidth,
          height: logoHeight,
          child: const FoodBagLogo(),
        ),
      ],
    );
  }
}

class FoodBagLogo extends StatelessWidget {
  const FoodBagLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: FoodBagLogoPainter());
  }
}

class FoodBagLogoPainter extends CustomPainter {
  static const logoBlue = LoginPage.ink;
  static const logoTeal = LoginPage.orange;
  static const logoMint = LoginPage.accent;
  static const baseSize = Size(330, 220);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(
      size.width / baseSize.width,
      size.height / baseSize.height,
    );
    canvas.translate(
      (size.width - baseSize.width * scale) / 2,
      (size.height - baseSize.height * scale) / 2,
    );
    canvas.scale(scale);

    final paint = Paint()..isAntiAlias = true;
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    paint
      ..style = PaintingStyle.fill
      ..color = logoMint.withValues(alpha: 0.18)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 22);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(55, 14, 220, 132),
        const Radius.circular(42),
      ),
      paint,
    );
    paint.maskFilter = null;

    paint
      ..style = PaintingStyle.fill
      ..color = Colors.white;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(67, 25, 196, 120),
        const Radius.circular(34),
      ),
      paint,
    );

    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..color = logoTeal;
    canvas.drawPath(
      Path()
        ..moveTo(93, 112)
        ..cubicTo(124, 62, 187, 62, 226, 105),
      paint,
    );
    canvas.drawCircle(const Offset(93, 112), 12, paint);
    canvas.drawCircle(const Offset(226, 105), 12, paint);

    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..color = logoBlue;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(111, 48, 108, 68),
        const Radius.circular(28),
      ),
      paint,
    );
    paint
      ..style = PaintingStyle.fill
      ..color = logoMint;
    canvas.drawCircle(const Offset(142, 82), 8, paint);
    canvas.drawCircle(const Offset(188, 82), 8, paint);
    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..color = logoBlue;
    canvas.drawLine(const Offset(165, 52), const Offset(165, 34), paint);
    canvas.drawLine(const Offset(150, 34), const Offset(180, 34), paint);

    _drawCenteredText(
      textPainter,
      canvas,
      'DND DRIVE',
      const Rect.fromLTWH(35, 158, 260, 44),
      30,
      logoBlue,
      FontStyle.normal,
      FontWeight.w800,
      letterSpacing: 2,
    );
  }

  void _drawCenteredText(
    TextPainter painter,
    Canvas canvas,
    String text,
    Rect rect,
    double size,
    Color color,
    FontStyle style,
    FontWeight weight, {
    double letterSpacing = 0,
  }) {
    painter.text = TextSpan(
      text: text,
      style: TextStyle(
        color: color,
        fontSize: size,
        fontStyle: style,
        fontWeight: weight,
        letterSpacing: letterSpacing,
      ),
    );
    painter.layout();
    final offset = Offset(
      rect.left + (rect.width - painter.width) / 2,
      rect.top + (rect.height - painter.height) / 2,
    );
    painter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
