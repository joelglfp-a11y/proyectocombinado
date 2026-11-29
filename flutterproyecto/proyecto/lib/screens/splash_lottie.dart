import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashLottie extends StatelessWidget {
  const SplashLottie({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEEEEE), // igual que tu splash nativo
      body: SizedBox.expand(
        child: Lottie.asset(
          'assets/Splash_Screen_json.json',
          repeat: false,
          fit: BoxFit.contain,
          onLoaded: (composition) {
            Future.delayed(composition.duration, () {
              if (!context.mounted) return;
              Navigator.pushReplacementNamed(context, 'login');
            });
          },
        ),
      ),
    );
  }
}
