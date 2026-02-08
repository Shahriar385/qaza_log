
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:qaza_log/app/theme/app_colors.dart';
import '../../../routes/app_pages.dart';
import '../controllers/launcher_controller.dart';
import '../../../utilities/custom_bottom_nav_view.dart';

class LauncherView extends GetView<LauncherController> {
  const LauncherView({super.key});
  @override
  Widget build(BuildContext context) {

    LauncherController controller = Get.put(LauncherController());




    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 65,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Qaza Log",
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.slate900
              ),
            ),

            Text(
                "Bismillah, let's track today.",
                style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey
                )
            )
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: InkWell(
              onTap: (){
                if(controller.isLoggedIn){
                  Get.toNamed(Routes.SETTINGS);
                }else{
                  Get.toNamed(Routes.AUTH);
                }

              },
              child: Icon(Icons.settings, color: AppColors.slate900, size: 30,),
            ),
          )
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
        color: AppColors.backgroundColor,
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
