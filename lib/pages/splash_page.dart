import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 150,
              height: 150,
              child: Image.asset('assets/logo.png'),
            ),
            const SizedBox(height: 20),
            SizedBox(width: 100, child: LinearProgressIndicator()),
          ],
        ),
      ),
    );
  }
}
