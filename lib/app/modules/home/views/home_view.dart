import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/modules/launcher/controllers/launcher_controller.dart';
import 'package:qaza_log/app/theme/app_colors.dart';
import 'package:qaza_log/app/utilities/bouncyTap.dart';
import 'package:shimmer/shimmer.dart';
import '../../../theme/theme_controller.dart';
import '../../../utilities/shimmer_effect.dart';
import '../../qaza/models/qaza_namaz_hive_model.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {

    final controller = Get.put(HomeController());
    final launcherController = Get.put(LauncherController());
    ThemeController themeController = Get.put(ThemeController());
    final qazaBox = Hive.box<QazaNamazHiveModel>('qaza_box');



    /// Flutter forced me to write here this two line of code
    // if(!controller.userBox.get("isLoggedIn", defaultValue: false)){
    //   controller.isLoading.value = false;
    // }

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      extendBodyBehindAppBar: false,
      body: Obx((){
        return controller.isLoading.value
          ? ShimmerEffect()
          : RefreshIndicator(
          color: AppColors.emerald500,
          backgroundColor: AppColors.slate900,
          onRefresh: () async {
            controller.overAllProgress(qazaBox);
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10, top: 20),
              child: Column(
                children: [
                  ///--------Spiritual Note Container--------///
                  Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color:themeController.isDark.value
                              ? AppColors.grey500.withOpacity(0.50)
                              :AppColors.emerald500.withOpacity(0.55), // glow color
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
                          top: 15,
                          left: 20,
                          child: Text(
                            "As-salaam-alaikum, ${controller.userBox.get("isLoggedIn", defaultValue: false)? controller.userBox.get('user_details')['displayName']: ""}",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                            padding: EdgeInsetsGeometry.only(top: 40, left: 20, bottom: 40, right: 20),
                            child: Obx((){
                              return Text(
                                '"${controller.isLoading.value? "Loading main content........" : controller.hadithText.value}"',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    height: 1.5,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FontStyle.italic
                                ),
                              );
                            })
                        ),
                        const SizedBox(height: 12,),
                        Obx((){
                          return Positioned(
                            bottom: 15,
                            right: 20,
                            child: Text(
                              "(${controller.isLoading.value? "Loading..." : controller.hadithRefText.value})",
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          );
                        })
                      ],
                    ),
                  ),
                  ///--------Spiritual Note Container--------///


                  SizedBox(height: 20,),


                  ///--------Overall Progress Container--------///
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.onSurface,
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: themeController.isDark.value
                          ? AppColors.greyColor.withOpacity(0.5)
                          : AppColors.grey300,
                          width: 1),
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
                        Text(
                          "Overall Progress",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: themeController.isDark.value
                                ? AppColors.grey100
                                : AppColors.darkOnBackgroundColor,
                          ),
                        ),
                        const SizedBox(height: 15),

                        Obx((){
                          // FIX: Check for division by zero
                          double progressValue = 0.0;
                          if (controller.totalQazaPrayers.value > 0) {
                            progressValue = (controller.totalQazaPrayers.value -
                                controller.totalRemainingPrayers.value) /
                                controller.totalQazaPrayers.value;
                          }

                          // FIX: Ensure progressValue is valid (not NaN or Infinity)
                          if (progressValue.isNaN || progressValue.isInfinite) {
                            progressValue = 0.0;
                          }

                          // FIX: Clamp value between 0 and 1
                          progressValue = progressValue.clamp(0.0, 1.0);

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
                                        child: Obx((){
                                          return !controller.isLoading.value? CircularProgressIndicator(
                                            value: progressValue,
                                            strokeWidth: 16,
                                            backgroundColor: themeController.isDark.value
                                                ? AppColors.grey800
                                                : AppColors.grey200,
                                            color: AppColors.primaryColor,
                                          ): CircularProgressIndicator(color: AppColors.emerald500,);
                                        })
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
                                        Obx((){
                                          return Text(
                                            // FIX: Check if totalQazaPrayers is 0
                                            controller.totalQazaPrayers.value == 0
                                                ? "0.0%"
                                                : "${(progressValue * 100).toStringAsFixed(1)}%",
                                            style: GoogleFonts.inter(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 24,
                                              color: AppColors.primaryColor,
                                            ),
                                          );
                                        }),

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
                                    Obx((){
                                      return !controller.isLoading.value? LinearProgressIndicator(
                                        value: progressValue,
                                        backgroundColor: themeController.isDark.value
                                            ? AppColors.grey800
                                            : AppColors.grey200,
                                        color: AppColors.primaryColor,
                                        minHeight: 6,
                                      ): LinearProgressIndicator(color: AppColors.emerald500,);
                                    }),
                                    const SizedBox(height: 8),
                                    controller.totalQazaPrayers.value.toInt()-controller.totalRemainingPrayers.value.toInt() == 0
                                        ?Text(
                                      "You haven't started praying your Qaza's yet",
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ) : Text(
                                      "You've completed ${controller.totalQazaPrayers.value.toInt()-controller.totalRemainingPrayers.value.toInt()} prayers so far. Ma Sha Allah!",
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    )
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
                          child: Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                height: 140,
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.onSurface,
                                  borderRadius: BorderRadius.circular(32),
                                  border: Border.all(color: AppColors.dhuhrColor.withOpacity(0.6), width: 1),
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
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                        height: 40,
                                        width: 40,
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: AppColors.dhuhrColor.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(100),
                                        ),
                                        child: Icon(LucideIcons.calculator, color: AppColors.asrColor,)
                                    ),

                                    const SizedBox(height: 20),

                                    Text(
                                        "Qaza Tracker",
                                        style: GoogleFonts.inter(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                          color: themeController.isDark.value
                                              ? AppColors.grey100
                                              : AppColors.darkOnBackgroundColor,
                                        )
                                    ),


                                    Obx((){
                                      return Text(
                                        "${controller.totalRemainingPrayers.toInt()} LEFT",
                                        style: GoogleFonts.inter(
                                          fontSize: 11,
                                          color: Colors.grey,
                                        ),
                                      );
                                    })
                                  ],
                                ),
                              ),
                              Positioned(
                                top: 10,
                                right: 5,
                                child: Icon(
                                  LucideIcons.calculator,
                                  color: AppColors.grey400.withOpacity(0.1),
                                  size: 70,
                                )
                              )
                            ],
                          )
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
                          child: Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                height: 140,
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.onSurface,
                                  borderRadius: BorderRadius.circular(32),
                                  border: Border.all(color: AppColors.ishaColor.withOpacity(0.6), width: 1),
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
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 40,
                                        width: 40,
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: AppColors.ishaColor.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(100),
                                        ),
                                        child: Image.asset("assets/images/salah.png", width: 24, height: 24, color: AppColors.ishaColor,)
                                    ),

                                    const SizedBox(height: 20),

                                    Text(
                                        "Daily Salah",
                                        style: GoogleFonts.inter(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                          color: themeController.isDark.value
                                              ? AppColors.grey100
                                              : AppColors.darkOnBackgroundColor,
                                        )
                                    ),


                                    Obx((){
                                      return Text(
                                        "${controller.dailyPrayerCompleted.value}/5 DONE",
                                        style: GoogleFonts.inter(
                                          fontSize: 11,
                                          color: Colors.grey,
                                        ),
                                      );
                                    })
                                  ],
                                ),
                              ),
                              Positioned(
                                  top: 10,
                                  right: 0,
                                  child: Image.asset("assets/images/salah.png", width: 70, height: 70, color: AppColors.grey400.withOpacity(0.2),)
                              ),

                            ],
                          )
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

                        Expanded(
                          child: Column(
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

                              Obx((){
                                return Text(
                                    "Complete ${controller.currentMileStone.value}'${controller.currentBadge()}' badge.",
                                    style: GoogleFonts.outfit(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.dhuhrColor.withAlpha(500)
                                    )

                                );
                              })
                            ],
                          ),
                        )
                      ],
                    ),
                  )


                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
