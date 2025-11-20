import 'package:app_study_schedule/app/modules/home/services/login_or_regis.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math' as math;

class WelcomeV3Controller extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController animationController;
  late AnimationController rotateController;
  late AnimationController pulseController;

  late Animation<double> fade;
  late Animation<Offset> slide;
  late Animation<double> scale;
  late Animation<double> rotate;
  late Animation<Offset> buttonSlide;

  @override
  void onInit() {
    super.onInit();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    // Animasi utama
    animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    // Animasi rotasi background
    rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    // Animasi pulse
    pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    // Setup animations
    fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    slide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: animationController,
            curve: const Interval(0.2, 0.8, curve: Curves.elasticOut),
          ),
        );

    scale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.2, 0.8, curve: Curves.elasticOut),
      ),
    );

    rotate = Tween<double>(
      begin: 0,
      end: 2 * math.pi,
    ).animate(rotateController);

    buttonSlide = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: animationController,
            curve: const Interval(0.4, 1.0, curve: Curves.elasticOut),
          ),
        );

    // Start animation
    animationController.forward();
  }

  double getParticleOffset(int index) {
    return math.sin(pulseController.value * math.pi + index) * 20;
  }

  double getParticleOpacity() {
    return 0.25 + (pulseController.value * 0.15);
  }

  double getPulseBlurRadius() {
    return 20 + (pulseController.value * 15);
  }

  double getPulseSpreadRadius() {
    return 5 + (pulseController.value * 5);
  }

  double getRotationAngle(int index) {
    return rotate.value + (index * math.pi / 3);
  }

  void navigateToLoginOrRegister() {
    Get.to(() => const LoginOrRegis());
  }

  @override
  void onClose() {
    animationController.dispose();
    rotateController.dispose();
    pulseController.dispose();
    super.onClose();
  }
}
