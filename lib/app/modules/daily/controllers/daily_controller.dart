import 'package:flutter/animation.dart';
import 'package:get/get.dart';

enum ExitDirection { left, right }

class DailyController extends GetxController with GetSingleTickerProviderStateMixin{
  //TODO: Implement DailyController

  late  AnimationController controller;
  late  Animation<Offset> slideAnimation;
  late  Animation<double> opacityAnimation;
  late  Animation<double> rotationAnimation;


  @override
  void onInit() {
    super.onInit();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200), // fast exit
    );

    _configureAnimations(ExitDirection.right);
  }




  void _configureAnimations(ExitDirection direction) {
    final double dx = direction == ExitDirection.right ? 1.3 : -1.3;
    final double rot = direction == ExitDirection.right ? 0.13 : -0.13;

    slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(dx, 0),
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeIn,
    ));

    opacityAnimation = Tween<double>(
      begin: 1,
      end: 0,
    ).animate(controller);

    rotationAnimation = Tween<double>(
      begin: 0,
      end: rot,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeOut,
    ));
  }


  /// LEFT button
  void markMiss() {
    if (controller.isAnimating) return;
    controller.reset();
    _configureAnimations(ExitDirection.left);
    controller.forward();
  }

  /// RIGHT button
  void markDone() {
    if (controller.isAnimating) return;
    controller.reset();
    _configureAnimations(ExitDirection.right);
    controller.forward();
  }



  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }
}
