import 'dart:ui';
import 'package:flutter/material.dart';

import '../ipmain.dart';

void main() {
  runApp(const MyApp());
}

// 🔥 ROOT APP
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoopedLandingPage(),
    );
  }
}

// 🔥 LANDING PAGE
class LoopedLandingPage extends StatelessWidget {
  const LoopedLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050505),
      body: Stack(
        children: [
          // 🔥 BACKGROUND GLOW
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.7, 0.9),
                  radius: 0.8,
                  colors: [
                    Color(0xFFFFD36B),
                    Color(0xFFFF7A2F),
                    Color(0xFFB41700),
                    Colors.transparent,
                  ],
                  stops: [0.0, 0.3, 0.6, 1.0],
                ),
              ),
            ),
          ),

          // 🔥 RED GLOW
          Positioned(
            right: -60,
            bottom: 120,
            child: _glowCircle(const Color(0xFFFF3C00)),
          ),

          // 🔥 PURPLE GLOW
          Positioned(
            left: 10,
            bottom: 30,
            child: _glowCircle(const Color(0xFF8D5CFF), size: 180),
          ),

          // 🔥 GLASS EFFECT
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Container(
                color: Colors.black.withOpacity(0.25),
              ),
            ),
          ),

          // 🔥 SIDE TEXT
          _sideText('TEROX', top: 90),

          // 🔥 MAIN CONTENT
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 LOGO
                  Row(
                    children: const [
                      Icon(Icons.favorite_border,
                          color: Colors.orange, size: 28),
                      SizedBox(width: 8),
                      Text(
                        'IdNexus',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  const Text(
                    'Welcome',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // 🔹 HEADLINE
                  const Text(
                    'Connect.\nShare.\nExplore.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 52,
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🔹 SUBTEXT
                  const Text(
                    'Meet new people, share your world, and stay updated with everything that matters to you.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // 🔥 ACTION BUTTON
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(50),
                      onTap: () {
                        // 👉 Navigate to login page here
                        Navigator.push(context, MaterialPageRoute(builder: (_) => ipmainp()));
                      },
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.2),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 REUSABLE GLOW WIDGET
  Widget _glowCircle(Color color, {double size = 250}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 140,
            spreadRadius: 30,
          ),
        ],
      ),
    );
  }

  // 🔥 SIDE TEXT
  Widget _sideText(String text, {required double top}) {
    return Positioned(
      left: 12,
      top: top,
      child: RotatedBox(
        quarterTurns: 3,
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white.withOpacity(0.4),
            fontSize: 12,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}