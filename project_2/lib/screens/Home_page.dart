import 'package:flutter/material.dart';
import 'package:project_2/screens/widgets/AppBar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: GlassAppBar(),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/close-up-modern-architecture-office-buildings.jpg',
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
