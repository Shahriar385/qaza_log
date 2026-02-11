import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:qaza_log/app/theme/app_colors.dart';
import '../../../routes/app_pages.dart';
import '../../../theme/theme_controller.dart';
import '../controllers/launcher_controller.dart';
import '../../../utilities/custom_bottom_nav_view.dart';

class LauncherView extends GetView<LauncherController> {
  const LauncherView({super.key});
  @override
  Widget build(BuildContext context) {

    LauncherController controller = Get.put(LauncherController());
    final themeController = Get.put(ThemeController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        toolbarHeight: 65,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Qaza Log",
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSecondary,
              ),
            ),

            Text(
                "Bismillah, let's track today.",
                style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: themeController.isDark.value
                        ? AppColors.grey700
                        : AppColors.slate400,

                )
            )
          ],
        ),
        actions: [

          Obx(() {
            return Container(
              decoration: BoxDecoration(
                color: themeController.isDark.value? AppColors.darkOnBackgroundColor :AppColors.grey200,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(8),
              child: InkWell(
                onTap: (){
                  themeController.toggleTheme();

                },
                child:  themeController.isDark.value
                    ? Icon(Icons.light_mode_outlined, color: themeController.isDark.value? AppColors.grey200 :AppColors.darkOnBackgroundColor, size: 24,)
                    : Icon(Icons.dark_mode_outlined, color: themeController.isDark.value? AppColors.darkOnBackgroundColor :AppColors.darkOnBackgroundColor, size: 24,),
              ),
            );
          }),

          SizedBox(width: 10,),

          Container(
              decoration: BoxDecoration(
                color: themeController.isDark.value? AppColors.darkOnBackgroundColor :AppColors.grey200,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(8),
              child:
              InkWell(
                onTap: (){
                  Get.toNamed(Routes.SETTINGS);
                },
                child: Icon(Icons.settings, color: themeController.isDark.value? AppColors.grey200 :AppColors.darkOnBackgroundColor, size: 24,),
              )
          ),

          SizedBox(width: 10,),

        ],
      ),

      body: PageView(
        controller: controller.pageController,
        onPageChanged: (index) {
          controller.navController.currentIndex.value = index;
        },
        physics: const BouncingScrollPhysics(),
        children: controller.screens,
      ),

      bottomNavigationBar: Container(
        color: Theme.of(context).colorScheme.surface,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(15,10,15,15),
          child: Obx(() => CustomBottomNav(
            margin: 0.0,
            currentIndex: controller.navController.currentIndex.value,
            onTap: (index) {
              controller.navController.changePage(index);

              if ((controller.pageController.page ?? 0).toInt() == index - 1 ||
                  (controller.pageController.page ?? 0).toInt() == index + 1) {
                // Animate if moving to adjacent page
                controller.pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              } else {
                // Jump instantly if skipping multiple pages
                controller.pageController.jumpToPage(index);
              }
            },

          )),
        ),
      ),
    );
  }

}
