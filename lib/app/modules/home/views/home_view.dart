import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/modules/launcher/controllers/launcher_controller.dart';
import 'package:qaza_log/app/theme/app_colors.dart';
import 'package:qaza_log/app/utilities/bouncyTap.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {

    HomeController controller = Get.put(HomeController());
    LauncherController launcherController = Get.put(LauncherController());


    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      extendBodyBehindAppBar: false,
      body: RefreshIndicator(
        color: AppColors.emerald500,
        backgroundColor: Colors.transparent,
        onRefresh: () async {
          Get.delete<HomeController>();
          Get.put(HomeController());
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 15, top: 20),
            child: Column(
              children: [

                ///--------Spiritual Note Container--------///
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.emerald500.withOpacity(0.55), // glow color
                        blurRadius: 40,   // softness
                        spreadRadius: 8,  // glow size
                        offset: const Offset(0, 15), // downward glow
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [

                      Positioned(
                        top: 0,
                        right: 0,
                        child: Transform.rotate(
                          angle: 0.5, // angle in radians (e.g., 0.5 ≈ 28.6°)
                          child: SvgPicture.asset(
                            "assets/images/quotation.svg",
                            color: AppColors.whiteColor.withOpacity(0.2),
                            width: 80,
                            height: 80,
                          ),
                        ),
                      ),

                      Positioned(
                        top: 20,
                        left: 20,
                        child: const Text(
                          "Spiritual Note",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: EdgeInsetsGeometry.only(top: 40, left: 20, bottom: 20, right: 20),
                        child: const Text(
                          "May Allah accept your incredible dedication and wrap you in His infinite mercy for clearing your debts to Him. Now, let every future prayer be a joyful and steadfast conversation with your Creator, rooted in the consistency He loves so dearly.",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              height: 1.5,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                ///--------Spiritual Note Container--------///


                SizedBox(height: 20,),


                ///--------Overall Progress Container--------///
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      // Bottom shadow only
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        offset: const Offset(0, 4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Overall Progress",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Obx((){
                        double progressValue = (controller.totalQazaPrayers.value - controller.totalRemainingPrayers.value) / controller.totalQazaPrayers.value;
                        return Row(
                          children: [

                            AnimatedBuilder(
                                animation: controller.circleAnimation,
                                builder: (BuildContext context, Widget? child) {
                                  return  SizedBox(
                                    width: 80,
                                    height: 80,
                                    child: Transform.rotate(
                                      angle: 1.5,
                                      child: CircularProgressIndicator(
                                        value: controller.circleAnimation.value,
                                        strokeWidth: 16,
                                        backgroundColor: AppColors.grey200,
                                        color: Colors.green,
                                      ),
                                    ),
                                  );
                                },
                            ),


                            SizedBox(width: 20,),

                            Expanded(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "${(progressValue * 100).toStringAsFixed(1)}%",
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 24,
                                          color: AppColors.primaryColor,
                                        ),
                                      ),
                                      Text(
                                        "${controller.totalQazaPrayers.value.toInt() - controller.totalRemainingPrayers.value.toInt()} / ${controller.totalQazaPrayers.value.toInt()}", // Replace with actual completed/total
                                        style: TextStyle(
                                          color: Colors.grey[500],
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  LinearProgressIndicator(
                                    value: progressValue,
                                    backgroundColor: Colors.grey[300],
                                    color: Colors.green,
                                    minHeight: 6,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "You've completed ${controller.totalQazaPrayers.value.toInt()-controller.totalRemainingPrayers.value.toInt()} prayers so far. Ma Sha Allah!",
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            )


                          ],
                        );
                      })

                    ],
                  ),
                ),
                ///--------Overall Progress Container--------///


                SizedBox(height: 20,),


                ///////////////////////////////////////////////
                Row(
                  children: [
                    Expanded(
                      child: BouncyTap(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          launcherController.navController.currentIndex.value = 2;
                          launcherController.pageController.animateToPage(
                            2,
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.emerald500.withOpacity(0.6), width: 1),
                            boxShadow: [
                              // Bottom shadow only
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                offset: const Offset(0, 4),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppColors.dhuhrColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: Icon(Icons.calculate_outlined, color: AppColors.asrColor,)
                              ),

                              const SizedBox(height: 12),

                              Text(
                                  "Qaza Tracker",
                                  style: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  )
                              ),


                              Text(
                                "${controller.totalRemainingPrayers.toInt()} LEFT",
                                style: GoogleFonts.inter(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),

                              )
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: 10,),

                    Expanded(
                      child: BouncyTap(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          launcherController.navController.currentIndex.value = 1;
                          launcherController.pageController.animateToPage(
                            1,
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.emerald500.withOpacity(0.6), width: 1),
                            boxShadow: [
                              // Bottom shadow only
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                offset: const Offset(0, 4),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppColors.ishaColor.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: Icon(Icons.check, color: AppColors.ishaColor,)
                              ),

                              const SizedBox(height: 12),

                              Text(
                                  "Daily Salah",
                                  style: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  )
                              ),


                              Text(
                                "0/5 DONE",
                                style: GoogleFonts.inter(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),

                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                //////////////////////////


                SizedBox(height: 20,),



                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  decoration: BoxDecoration(
                    color: AppColors.dhuhrColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.dhuhrColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(100,),
                          ),
                          child: Icon(LucideIcons.trophy, color: AppColors.dhuhrColor, size: 20,)
                      ),

                      SizedBox(width: 20,),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              "Current Milestone",
                              style: GoogleFonts.outfit(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF78350e)
                              )
                          ),

                          SizedBox(height: 2,),

                          Text(
                              "Complete 50 more Qaza to unlock \n'Diligent' badge.",
                              style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.dhuhrColor.withAlpha(500)
                              )

                          ),
                        ],
                      )
                    ],
                  ),
                )


              ],
            ),
          ),
        ),
      ),
    );
  }
}
