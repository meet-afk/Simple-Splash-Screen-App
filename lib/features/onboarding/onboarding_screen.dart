import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/storage/storage_service.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<_OnboardingData> _pages = const [
    _OnboardingData(
      bgColor: Color(0xFF4A7C59),
      accentColor: Color(0xFF6BAF80),
      title: 'Quality',
      description:
          'Sell your farm fresh products directly to consumers, cutting out the middleman and reducing emissions of the global supply chain.',
      illustration: _IllustrationType.farm,
    ),
    _OnboardingData(
      bgColor: Color(0xFFA0714F),
      accentColor: Color(0xFFC49070),
      title: 'Convenient',
      description:
          'Our team of delivery drivers will make sure your orders are picked up on time and promptly delivered to your customers.',
      illustration: _IllustrationType.house,
    ),
    _OnboardingData(
      bgColor: Color(0xFFD4A017),
      accentColor: Color(0xFFE8C040),
      title: 'Local',
      description:
          'We love the earth and know you do too! Join us in reducing our local carbon footprint one order at a time.',
      illustration: _IllustrationType.tree,
    ),
  ];

  Future<void> _onJoin() async {
    await StorageService().setOnboardingDone();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemCount: _pages.length,
            itemBuilder: (_, i) => _OnboardingPage(data: _pages[i]),
          ),
          // Bottom card overlay
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _BottomCard(
              currentPage: _currentPage,
              pageCount: _pages.length,
              controller: _controller,
              pages: _pages,
              onJoin: _onJoin,
              onLogin: () => Navigator.pushReplacementNamed(context, '/login'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class _BottomCard extends StatelessWidget {
  final int currentPage;
  final int pageCount;
  final PageController controller;
  final List<_OnboardingData> pages;
  final VoidCallback onJoin;
  final VoidCallback onLogin;

  const _BottomCard({
    required this.currentPage,
    required this.pageCount,
    required this.controller,
    required this.pages,
    required this.onJoin,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 24,
            offset: Offset(0, -6),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.divider,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          // Title
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              pages[currentPage].title,
              key: ValueKey(currentPage),
              style: AppTextStyles.headlineLarge,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 14),
          // Description
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              pages[currentPage].description,
              key: ValueKey('desc_$currentPage'),
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 28),
          // Page indicator
          SmoothPageIndicator(
            controller: controller,
            count: pageCount,
            effect: ExpandingDotsEffect(
              activeDotColor: pages[currentPage].bgColor,
              dotColor: AppColors.divider,
              dotHeight: 8,
              dotWidth: 8,
              expansionFactor: 3,
            ),
          ),
          const SizedBox(height: 28),
          // CTA button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: onJoin,
              style: ElevatedButton.styleFrom(
                backgroundColor: pages[currentPage].bgColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
              child: Text(
                'Join the movement!',
                style: AppTextStyles.labelLarge,
              ),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: onLogin,
            child: Text(
              'Login',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textMedium,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final _OnboardingData data;
  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      height: size.height * 0.58,
      color: data.bgColor,
      child: Stack(
        children: [
          // Background circles
          Positioned(
            top: -40,
            left: -40,
            child: _Circle(size: 180, color: data.accentColor),
          ),
          Positioned(
            bottom: 40,
            right: -30,
            child: _Circle(size: 140, color: data.accentColor),
          ),
          // Illustration
          Positioned.fill(
            child: Center(
              child: _Illustration(type: data.illustration),
            ),
          ),
        ],
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  final double size;
  final Color color;
  const _Circle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withAlpha(80),
      ),
    );
  }
}

class _Illustration extends StatelessWidget {
  final _IllustrationType type;
  const _Illustration({required this.type});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 220,
      child: CustomPaint(
        painter: _IllustrationPainter(type: type),
      ),
    );
  }
}

enum _IllustrationType { farm, house, tree }

class _IllustrationPainter extends CustomPainter {
  final _IllustrationType type;
  _IllustrationPainter({required this.type});

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case _IllustrationType.farm:
        _drawFarm(canvas, size);
        break;
      case _IllustrationType.house:
        _drawHouse(canvas, size);
        break;
      case _IllustrationType.tree:
        _drawTree(canvas, size);
        break;
    }
  }

  void _drawFarm(Canvas canvas, Size size) {
    final p = Paint()..style = PaintingStyle.fill;
    final w = size.width;
    final h = size.height;

    // Ground
    p.color = const Color(0xFF2D5A1B);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, h * 0.72, w, h * 0.28),
        const Radius.circular(12),
      ),
      p,
    );

    // Barn (red)
    p.color = const Color(0xFFCC3333);
    canvas.drawRect(Rect.fromLTWH(w * 0.18, h * 0.42, w * 0.55, h * 0.32), p);

    // Barn roof
    p.color = const Color(0xFF8B1A1A);
    final roof = Path()
      ..moveTo(w * 0.08, h * 0.42)
      ..lineTo(w * 0.45, h * 0.18)
      ..lineTo(w * 0.83, h * 0.42)
      ..close();
    canvas.drawPath(roof, p);

    // Barn door
    p.color = const Color(0xFF6B2A00);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.36, h * 0.58, w * 0.2, h * 0.16),
        const Radius.circular(4),
      ),
      p,
    );

    // Fence posts
    p.color = Colors.white.withAlpha(200);
    for (int i = 0; i < 5; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * (0.05 + i * 0.2), h * 0.68, 6, h * 0.12),
          const Radius.circular(2),
        ),
        p,
      );
    }
    // Fence rails
    canvas.drawRect(Rect.fromLTWH(w * 0.04, h * 0.72, w * 0.92, 4), p);
    canvas.drawRect(Rect.fromLTWH(w * 0.04, h * 0.76, w * 0.92, 4), p);

    // Clouds
    _drawCloud(canvas, size, w * 0.1, h * 0.08);
    _drawCloud(canvas, size, w * 0.6, h * 0.05);

    // Sun
    p.color = const Color(0xFFFFD700);
    canvas.drawCircle(Offset(w * 0.85, h * 0.12), 18, p);
  }

  void _drawCloud(Canvas canvas, Size size, double x, double y) {
    final p = Paint()
      ..color = Colors.white.withAlpha(220)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(x, y), 16, p);
    canvas.drawCircle(Offset(x + 14, y - 6), 12, p);
    canvas.drawCircle(Offset(x + 26, y), 14, p);
    canvas.drawRect(Rect.fromLTWH(x - 6, y, 48, 16), p);
  }

  void _drawHouse(Canvas canvas, Size size) {
    final p = Paint()..style = PaintingStyle.fill;
    final w = size.width;
    final h = size.height;

    // Ground
    p.color = const Color(0xFF6B8E4E);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, h * 0.72, w, h * 0.28),
        const Radius.circular(12),
      ),
      p,
    );

    // House body
    p.color = const Color(0xFFF5E6C8);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.2, h * 0.44, w * 0.6, h * 0.30),
        const Radius.circular(6),
      ),
      p,
    );

    // Roof
    p.color = const Color(0xFFB87333);
    final roof = Path()
      ..moveTo(w * 0.1, h * 0.44)
      ..lineTo(w * 0.5, h * 0.18)
      ..lineTo(w * 0.9, h * 0.44)
      ..close();
    canvas.drawPath(roof, p);

    // Door
    p.color = const Color(0xFF8B6914);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.41, h * 0.58, w * 0.18, h * 0.16),
        const Radius.circular(8),
      ),
      p,
    );

    // Windows
    p.color = const Color(0xFF87CEEB);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.25, h * 0.50, w * 0.12, h * 0.12),
        const Radius.circular(4),
      ),
      p,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.63, h * 0.50, w * 0.12, h * 0.12),
        const Radius.circular(4),
      ),
      p,
    );

    // Chimney
    p.color = const Color(0xFF8B4513);
    canvas.drawRect(Rect.fromLTWH(w * 0.66, h * 0.22, w * 0.08, h * 0.14), p);

    // Smoke
    p.color = Colors.grey.withAlpha(100);
    canvas.drawCircle(Offset(w * 0.70, h * 0.18), 8, p);
    canvas.drawCircle(Offset(w * 0.73, h * 0.12), 6, p);

    // Tree
    p.color = const Color(0xFF2D7A2D);
    canvas.drawCircle(Offset(w * 0.15, h * 0.58), 22, p);
    p.color = const Color(0xFF4A5A2A);
    canvas.drawRect(Rect.fromLTWH(w * 0.12, h * 0.70, 8, h * 0.08), p);

    _drawCloud(canvas, size, w * 0.1, h * 0.07);
  }

  void _drawTree(Canvas canvas, Size size) {
    final p = Paint()..style = PaintingStyle.fill;
    final w = size.width;
    final h = size.height;

    // Ground
    p.color = const Color(0xFFC8831A);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, h * 0.72, w, h * 0.28),
        const Radius.circular(12),
      ),
      p,
    );

    // Big autumn tree left
    p.color = const Color(0xFFCC4400);
    canvas.drawCircle(Offset(w * 0.25, h * 0.42), 40, p);
    p.color = const Color(0xFFFF6622);
    canvas.drawCircle(Offset(w * 0.22, h * 0.38), 28, p);

    p.color = const Color(0xFF5C3A1E);
    canvas.drawRect(Rect.fromLTWH(w * 0.22, h * 0.62, 10, h * 0.14), p);

    // Bare tree right
    final strokeP = Paint()
      ..color = const Color(0xFF5C3A1E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
        Offset(w * 0.72, h * 0.72), Offset(w * 0.72, h * 0.28), strokeP);
    strokeP.strokeWidth = 3;
    canvas.drawLine(
        Offset(w * 0.72, h * 0.42), Offset(w * 0.58, h * 0.30), strokeP);
    canvas.drawLine(
        Offset(w * 0.72, h * 0.36), Offset(w * 0.85, h * 0.24), strokeP);
    canvas.drawLine(
        Offset(w * 0.72, h * 0.52), Offset(w * 0.60, h * 0.46), strokeP);
    canvas.drawLine(
        Offset(w * 0.72, h * 0.52), Offset(w * 0.84, h * 0.46), strokeP);

    // Leaves (orange circles scattered)
    p.color = const Color(0xFFFF8C00);
    canvas.drawCircle(Offset(w * 0.60, h * 0.28), 10, p);
    canvas.drawCircle(Offset(w * 0.85, h * 0.20), 8, p);
    canvas.drawCircle(Offset(w * 0.76, h * 0.22), 9, p);

    // Pumpkin
    p.color = const Color(0xFFFF6600);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(w * 0.48, h * 0.74), width: 28, height: 22),
      p,
    );
    p.color = const Color(0xFF228B22);
    canvas.drawLine(
        Offset(w * 0.48, h * 0.68), Offset(w * 0.48, h * 0.63), strokeP..strokeWidth = 3);

    _drawCloud(canvas, size, w * 0.5, h * 0.06);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _OnboardingData {
  final Color bgColor;
  final Color accentColor;
  final String title;
  final String description;
  final _IllustrationType illustration;

  const _OnboardingData({
    required this.bgColor,
    required this.accentColor,
    required this.title,
    required this.description,
    required this.illustration,
  });
}
