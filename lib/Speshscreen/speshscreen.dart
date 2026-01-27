import 'package:flutter/material.dart';
import 'dart:math' as math;

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _BalmiraSplashScreenState();
}

class _BalmiraSplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _sunController;
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _elementsController;
  late AnimationController _raysController;

  late Animation<double> _sunScaleAnimation;
  late Animation<double> _sunRotateAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _logoSlideAnimation;
  late Animation<double> _textFadeAnimation;
  late Animation<double> _textSlideAnimation;
  late Animation<double> _elementsFadeAnimation;
  late Animation<double> _raysAnimation;

  @override
  void initState() {
    super.initState();

    // Sun animation controller
    _sunController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    // Logo animation controller
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Text animation controller
    _textController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Elements animation controller
    _elementsController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    // Continuous rays rotation
    _raysController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();

    // Sun animations
    _sunScaleAnimation = CurvedAnimation(
      parent: _sunController,
      curve: Curves.elasticOut,
    );

    _sunRotateAnimation = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _sunController, curve: Curves.easeInOut),
    );

    // Logo animations
    _logoFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeIn),
    );

    _logoSlideAnimation = Tween<double>(begin: 50, end: 0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutCubic),
    );

    // Text animations
    _textFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeIn),
    );

    _textSlideAnimation = Tween<double>(begin: 30, end: 0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic),
    );

    // Elements fade animation
    _elementsFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _elementsController, curve: Curves.easeIn),
    );

    // Rays animation
    _raysAnimation = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      _raysController,
    );

    // Start animations in sequence
    _startAnimations();
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _sunController.forward();

    await Future.delayed(const Duration(milliseconds: 600));
    _elementsController.forward();

    await Future.delayed(const Duration(milliseconds: 400));
    _logoController.forward();

    await Future.delayed(const Duration(milliseconds: 300));
    _textController.forward();

    // Navigate to home after animations complete
    await Future.delayed(const Duration(milliseconds: 2000));
    // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
  }

  @override
  void dispose() {
    _sunController.dispose();
    _logoController.dispose();
    _textController.dispose();
    _elementsController.dispose();
    _raysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF87CEEB), // Sky blue
              Color(0xFFB0E0E6), // Powder blue
            ],
          ),
        ),
        child: Stack(
          children: [
            // Animated clouds background
            ...List.generate(5, (index) => _buildAnimatedCloud(index)),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animated sun with logo
                  AnimatedBuilder(
                    animation: _sunController,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _sunScaleAnimation.value,
                        child: Transform.rotate(
                          angle: _sunRotateAnimation.value,
                          child: _buildSunWithElements(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 40),

                  // Animated BALMITRA text
                  AnimatedBuilder(
                    animation: _logoController,
                    builder: (context, child) {
                      return Opacity(
                        opacity: _logoFadeAnimation.value,
                        child: Transform.translate(
                          offset: Offset(0, _logoSlideAnimation.value),
                          child: _buildLogoText(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 12),

                  // Animated subtitle
                  AnimatedBuilder(
                    animation: _textController,
                    builder: (context, child) {
                      return Opacity(
                        opacity: _textFadeAnimation.value,
                        child: Transform.translate(
                          offset: Offset(0, _textSlideAnimation.value),
                          child: _buildSubtitleText(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Animated bottom grass
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: AnimatedBuilder(
                animation: _elementsController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _elementsFadeAnimation.value,
                    child: _buildGrassBottom(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedCloud(int index) {
    final double topPosition = 50.0 + (index * 80.0);
    final double delay = index * 0.5;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: -100, end: MediaQuery.of(context).size.width + 100),
      duration: Duration(seconds: 15 + index * 2),
      builder: (context, value, child) {
        return Positioned(
          top: topPosition,
          left: value % (MediaQuery.of(context).size.width + 200) - 100,
          child: Opacity(
            opacity: 0.7,
            child: Container(
              width: 80 + (index * 10.0),
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        );
      },
      onEnd: () {
        setState(() {});
      },
    );
  }

  Widget _buildSunWithElements() {
    return AnimatedBuilder(
      animation: _raysController,
      builder: (context, child) {
        return SizedBox(
          width: 280,
          height: 280,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Rotating sun rays
              Transform.rotate(
                angle: _raysAnimation.value,
                child: CustomPaint(
                  size: const Size(280, 280),
                  painter: SunRaysPainter(),
                ),
              ),

              // Main sun circle
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFFD700),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFD700).withOpacity(0.5),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Sun face
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Eyes
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildEye(),
                            const SizedBox(width: 25),
                            _buildEye(),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Smile
                        Container(
                          width: 50,
                          height: 25,
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: const Color(0xFF8B4513),
                                width: 3,
                              ),
                            ),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(25),
                              bottomRight: Radius.circular(25),
                            ),
                          ),
                        ),
                        // Cheeks
                        const SizedBox(height: 5),
                      ],
                    ),
                    // Cheeks
                    Positioned(
                      left: 20,
                      top: 70,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFFF9999),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 20,
                      top: 70,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFFF9999),
                        ),
                      ),
                    ),
                    // Hat
                    Positioned(
                      top: 10,
                      child: Container(
                        width: 60,
                        height: 25,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDC143C),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: const Color(0xFF8B0000),
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Surrounding elements with fade animation
              AnimatedBuilder(
                animation: _elementsController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _elementsFadeAnimation.value,
                    child: child,
                  );
                },
                child: Stack(
                  children: [
                    // Gujarati letters and objects around sun
                    _buildFloatingElement(
                      '🐰',
                      -110,
                      -80,
                      0.5,
                    ),
                    _buildFloatingElement(
                      '🦚',
                      -130,
                      20,
                      1.0,
                    ),
                    _buildFloatingElement(
                      '🐘',
                      -120,
                      100,
                      1.5,
                    ),
                    _buildFloatingElement(
                      '🏺',
                      100,
                      -70,
                      0.8,
                    ),
                    _buildFloatingElement(
                      '🌀',
                      110,
                      50,
                      1.2,
                    ),
                    _buildFloatingElement(
                      '🌺',
                      -30,
                      140,
                      1.8,
                    ),
                    _buildFloatingElement(
                      '🌺',
                      60,
                      140,
                      2.0,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEye() {
    return Container(
      width: 18,
      height: 22,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF8B4513), width: 2),
      ),
      child: Align(
        alignment: Alignment.center,
        child: Container(
          width: 10,
          height: 10,
          decoration: const BoxDecoration(
            color: Color(0xFF8B4513),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingElement(
      String emoji, double x, double y, double delay) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 800),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(x * value, y * value),
          child: Transform.scale(
            scale: value,
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 32),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLogoText() {
    final colors = [
      const Color(0xFFE74C3C), // B - red
      const Color(0xFFFF9800), // A - orange
      const Color(0xFF2ECC71), // L - green
      const Color(0xFF3498DB), // M - blue
      const Color(0xFF9B59B6), // I - purple
      const Color(0xFFF39C12), // T - yellow-orange
      const Color(0xFFE91E63), // R - pink
      const Color(0xFF1ABC9C), // A - turquoise
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: 'BALMITRA'.split('').asMap().entries.map((entry) {
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: Duration(milliseconds: 600 + (entry.key * 100)),
          curve: Curves.elasticOut,
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: Transform.rotate(
                angle: (1 - value) * 0.5,
                child: Text(
                  entry.value,
                  style: TextStyle(
                    fontSize: 56,
                    fontWeight: FontWeight.w900,
                    color: colors[entry.key],
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: const Offset(2, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }

  Widget _buildSubtitleText() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Text(
        'Gujarati Fun Pathshala',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xFF2C3E50),
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildGrassBottom() {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF7CB342).withOpacity(0.8),
            const Color(0xFF558B2F),
          ],
        ),
      ),
      child: CustomPaint(
        painter: GrassPainter(),
      ),
    );
  }
}

class SunRaysPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFD700)
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);
    final rayCount = 16;
    final innerRadius = 90.0;
    final outerRadius = 130.0;

    for (int i = 0; i < rayCount; i++) {
      final angle = (2 * math.pi / rayCount) * i;
      final nextAngle = (2 * math.pi / rayCount) * (i + 0.5);

      final innerPoint1 = Offset(
        center.dx + innerRadius * math.cos(angle),
        center.dy + innerRadius * math.sin(angle),
      );

      final outerPoint = Offset(
        center.dx + outerRadius * math.cos(nextAngle),
        center.dy + outerRadius * math.sin(nextAngle),
      );

      final innerPoint2 = Offset(
        center.dx + innerRadius * math.cos(angle + (2 * math.pi / rayCount)),
        center.dy + innerRadius * math.sin(angle + (2 * math.pi / rayCount)),
      );

      final path = Path()
        ..moveTo(innerPoint1.dx, innerPoint1.dy)
        ..lineTo(outerPoint.dx, outerPoint.dy)
        ..lineTo(innerPoint2.dx, innerPoint2.dy)
        ..close();

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GrassPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF7CB342)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (double i = 0; i < size.width; i += 15) {
      final path = Path();
      path.moveTo(i, size.height);
      path.quadraticBezierTo(
        i + 5,
        size.height - 20,
        i + 3,
        size.height - 30,
      );
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}