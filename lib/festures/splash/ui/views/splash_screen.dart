import 'package:bookly/core/theming/styles.dart';
import 'package:bookly/festures/splash/ui/views/widgets/splash_body.dart';
import 'package:flutter/material.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(body: SplashBody()


    );
  }
}
