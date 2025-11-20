import 'package:app_study_schedule/app/modules/home/services/login_or_regis.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:get/get.dart';

class WelcomeV3 extends StatefulWidget {
  const WelcomeV3({super.key});

  @override
  State<WelcomeV3> createState() => _WelcomeV3State();
}

class _WelcomeV3State extends State<WelcomeV3> with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _rotateController;
  late AnimationController _pulseController;

  late Animation<double> _fade;
  late Animation<Offset> _slide;
  late Animation<double> _scale;
  late Animation<double> _rotate;

  @override
  void initState() {
    super.initState();

    // Animasi utama
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    // Animasi rotasi background
    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    // Animasi pulse
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.2, 0.8, curve: Curves.elasticOut),
          ),
        );

    _scale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.8, curve: Curves.elasticOut),
      ),
    );

    _rotate = Tween<double>(
      begin: 0,
      end: 2 * math.pi,
    ).animate(_rotateController);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _rotateController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2), Color(0xFFf093fb)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            // Background animasi geometris
            ...List.generate(5, (index) {
              return AnimatedBuilder(
                animation: _rotateController,
                builder: (context, child) {
                  return Positioned(
                    left: size.width * (0.1 + index * 0.15),
                    top: size.height * (0.2 + index * 0.12),
                    child: Transform.rotate(
                      angle: _rotate.value + (index * math.pi / 3),
                      child: Opacity(
                        opacity: 0.08,
                        child: Container(
                          width: 80 + (index * 20.0),
                          height: 80 + (index * 20.0),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            }),

            // Partikel floating
            ...List.generate(8, (index) {
              return AnimatedBuilder(
                animation: _pulseController,
                builder: (context, child) {
                  final offset =
                      math.sin(_pulseController.value * math.pi + index) * 20;
                  return Positioned(
                    left: size.width * (0.1 + (index % 3) * 0.3),
                    top: size.height * (0.15 + (index ~/ 3) * 0.25) + offset,
                    child: Opacity(
                      opacity: 0.25 + (_pulseController.value * 0.15),
                      child: Container(
                        width: 6 + (index % 3 * 4.0),
                        height: 6 + (index % 3 * 4.0),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  );
                },
              );
            }),

            // Content utama
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.07,
                  vertical: size.height * 0.04,
                ),
                child: FadeTransition(
                  opacity: _fade,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: size.height * 0.05),

                      // Logo/Brand dengan pulse effect
                      SlideTransition(
                        position: _slide,
                        child: ScaleTransition(
                          scale: _scale,
                          child: AnimatedBuilder(
                            animation: _pulseController,
                            builder: (context, child) {
                              return Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.3),
                                      blurRadius:
                                          20 + (_pulseController.value * 15),
                                      spreadRadius:
                                          5 + (_pulseController.value * 5),
                                    ),
                                  ],
                                ),
                                child: Text(
                                  "StudyTeach",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: size.width * 0.11,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.5,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black.withOpacity(0.3),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      SizedBox(height: size.height * 0.08),

                      // Card konten dengan glassmorphism
                      SlideTransition(
                        position: _slide,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: size.width * 0.06,
                            vertical: size.height * 0.04,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Heading
                              Text(
                                "Mulai Perjalananmu",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: size.width * 0.08,
                                  fontWeight: FontWeight.bold,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: size.height * 0.025),

                              // Subtext
                              Text(
                                "Bergabunglah dengan ribuan\npelajar yang telah sukses.\nWaktunya kamu mencapai\nimpianmu bersama kami!",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 16,
                                  height: 1.5,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: size.height * 0.04),

                      // Dots Indicator dengan animasi
                      ScaleTransition(
                        scale: _scale,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [_dot(), _dot(), _dot(active: true)],
                        ),
                      ),

                      const Spacer(),

                      // Button "Mulai" dengan gradient dan shadow
                      // Gunakan GestureDetector yang lebih reliable
                      SlideTransition(
                        position:
                            Tween<Offset>(
                              begin: const Offset(0, 0.5),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: _controller,
                                curve: const Interval(
                                  0.4,
                                  1.0,
                                  curve: Curves.elasticOut,
                                ),
                              ),
                            ),
                        child: GestureDetector(
                          onTap: () {
                            print("Button clicked!"); // Untuk debug
                            Get.offAll(() => const LoginOrRegis());
                          },
                          child: Container(
                            width: double.infinity,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white.withOpacity(0.9),
                                  Colors.white.withOpacity(0.7),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 15,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Selanjutnya",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF667eea),
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    color: const Color(0xFF667eea),
                                    size: 24,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: size.height * 0.02),
                    ],
                  ),
                ),
              ),
            ),

            // Glassmorphism bottom decoration
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: _fade,
                child: Container(
                  height: size.height * 0.12,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.15),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot({bool active = false}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 5),
      width: active ? 12 : 8,
      height: active ? 12 : 8,
      decoration: BoxDecoration(
        color: active ? Colors.white : Colors.white.withOpacity(0.5),
        shape: BoxShape.circle,
        boxShadow: active
            ? [
                BoxShadow(
                  color: Colors.white.withOpacity(0.5),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ]
            : [],
      ),
    );
  }
}
