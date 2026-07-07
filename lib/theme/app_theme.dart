import 'package:flutter/material.dart';

/// Centralized vibrant, youthful design system for the app.
/// Designed for a 9-25 year old audience: bold gradients, bouncy
/// rounded shapes, playful colors, and high-energy visuals.
class AppTheme {
  AppTheme._();

  // ---------------------------------------------------------------
  // Brand color palette — bright, high-energy, Gen-Z friendly
  // ---------------------------------------------------------------
  static const Color hotPink = Color(0xFFFF3D8A);
  static const Color electricPurple = Color(0xFF8B5CF6);
  static const Color skyBlue = Color(0xFF38BDF8);
  static const Color sunOrange = Color(0xFFFF8A3D);
  static const Color limeGreen = Color(0xFF22E5A8);
  static const Color sunnyYellow = Color(0xFFFFD23D);
  static const Color deepViolet = Color(0xFF6D28D9);
  static const Color bgLight = Color(0xFFFFF7FB);
  static const Color textDark = Color(0xFF2D1B42);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [hotPink, electricPurple, skyBlue],
  );

  static const LinearGradient sunsetGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [sunOrange, hotPink],
  );

  static const LinearGradient candyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [electricPurple, hotPink],
  );

  static const LinearGradient freshGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [limeGreen, skyBlue],
  );

  static List<BoxShadow> softShadow(Color color, {double alpha = 0.35}) => [
    BoxShadow(
      color: color.withValues(alpha: alpha),
      blurRadius: 18,
      offset: const Offset(0, 8),
    ),
  ];

  static ThemeData get themeData {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: electricPurple,
        brightness: Brightness.light,
        primary: electricPurple,
        secondary: hotPink,
        tertiary: skyBlue,
      ),
      scaffoldBackgroundColor: bgLight,
      fontFamily: 'Roboto',
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: textDark,
        displayColor: textDark,
      ),
      cardTheme: CardThemeData(
        elevation: 6,
        color: Colors.white,
        shadowColor: electricPurple.withValues(alpha: 0.15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: textDark,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: hotPink,
          foregroundColor: Colors.white,
          elevation: 6,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: electricPurple,
          side: const BorderSide(color: electricPurple, width: 2.5),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}

/// A bouncy scale-in animation wrapper, useful for making cards and
/// buttons feel more alive when they first appear.
class BounceIn extends StatefulWidget {
  final Widget child;
  final Duration delay;
  const BounceIn({super.key, required this.child, this.delay = Duration.zero});

  @override
  State<BounceIn> createState() => _BounceInState();
}

class _BounceInState extends State<BounceIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(scale: _scale, child: widget.child);
  }
}
