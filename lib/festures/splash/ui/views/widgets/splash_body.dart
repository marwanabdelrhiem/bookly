import 'package:bookly/core/routing/routes.dart';
import 'package:bookly/core/theming/colors_app.dart';
import 'package:flutter/material.dart';

class SplashBody extends StatefulWidget {
  const SplashBody({super.key});

  @override
  State<SplashBody> createState() => _SplashBodyState();
}

class _SplashBodyState extends State<SplashBody> with TickerProviderStateMixin {
  late AnimationController _bScaleController;
  late Animation<double> _bScaleAnimation;
  late AnimationController _textTypingController;
  late Animation<int> _typingAnimation;

  final String fullText = 'OOKS TO READ';
  bool showRest = false;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _startAnimation();
  }

  void _initAnimations() {
    _bScaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _bScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _bScaleController, curve: Curves.easeOutBack),
    );

    _textTypingController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: fullText.length * 80),
    );

    _typingAnimation = StepTween(begin: 0, end: fullText.length)
        .animate(_textTypingController)
      ..addListener(() {
        setState(() {});
      });
  }

  Future<void> _startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 300));
    await _bScaleController.forward();

    await Future.delayed(const Duration(milliseconds: 500));
    setState(() => showRest = true);
    await _textTypingController.forward();

    await Future.delayed(const Duration(milliseconds: 1000));


    Navigator.pushReplacementNamed(context, Routes.login);
  }

  @override
  void dispose() {
    _bScaleController.dispose();
    _textTypingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String typedText =
    fullText.substring(0, _typingAnimation.value.clamp(0, fullText.length));

    return Container(
      color: ColorsApp.primaryColor,
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ScaleTransition(
            scale: _bScaleAnimation,
            child: const Text(
              'B',
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),
          const SizedBox(width: 4),
          if (showRest)
            Text(
              typedText,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
        ],
      ),
    );
  }
}