import 'package:flutter/material.dart';
import '../widgets/onboarding_page.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  void nextPage() {
    if (currentIndex == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        onPageChanged: (index) {
          setState(() => currentIndex = index);
        },
        children: [
          const OnboardingPage(
            title: "Welcome",
            description: "A simple and clean onboarding experience",
          ),
          const OnboardingPage(
            title: "Fast & Secure",
            description: "Your data is safe with us",
          ),
          OnboardingPage(
            title: "Get Started",
            description: "Let’s begin the journey",
            showButton: true,
            onPressed: nextPage,
          ),
        ],
      ),
    );
  }
}
