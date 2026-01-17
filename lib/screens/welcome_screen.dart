import 'dart:async';
import 'package:flutter/material.dart';
import 'package:bibar/screens/registration_screen.dart';



class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final List<String> shoes = [
    "assets/images/download (2).png",
    "assets/images/download (3).png",
    "assets/images/Nike Air Max Plus (1).png",
    "assets/images/download (4).png",
    "assets/images/Nike air max plus.png",
  ];

  late PageController _pageController;
  late Timer _timer;
  int currentPage = 0;

  @override
  void initState() {
    super.initState();

    _pageController = PageController(viewportFraction: 0.8);

    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (!mounted || !_pageController.hasClients) return;

      currentPage++;

      if (currentPage >= shoes.length) {
        currentPage = 0;
      }

      _pageController.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });

    Future.delayed(const Duration(seconds: 10), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const RegistrationScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 25),
          const Text(
            "Welcome",
            style: TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(
            height: 260,
            child: PageView.builder(
              controller: _pageController,
              itemCount: shoes.length,
              itemBuilder: (context, index) {
                return AnimatedBuilder(
                  animation: _pageController,
                  builder: (context, child) {
                    double value = 1.0;
                    if (_pageController.position.haveDimensions) {
                      value = (_pageController.page! - index).abs();
                      value = (1 - value).clamp(0.0, 1.0);
                    }
                    return Opacity(
                      opacity: value,
                      child: Transform.scale(scale: value, child: child),
                    );
                  },
                  child: Image.asset(shoes[index], fit: BoxFit.contain),
                );
              },
            ),
          ),

          SizedBox(height: 18),
          Text("//Let's get started", style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
