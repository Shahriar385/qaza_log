import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/services/notification_service.dart';
import 'package:qaza_log/app/utilities/bouncyTap.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/theme_controller.dart';
import '../../profile/controllers/profile_controller.dart';
import '../controllers/qaza_controller.dart';

class QazaPrayerCard extends StatelessWidget{

  Icon prayerIcon;
  String prayerName;
  int remainingQazaPrayers;
  int totalQazaPrayers;
  Color? progressColor;


  QazaPrayerCard({
    super.key,
    required this.prayerIcon,
    required this.prayerName,
    required this.remainingQazaPrayers,
    required this.totalQazaPrayers,
    this.progressColor,
  });

  @override
  Widget build(BuildContext context) {

    /// If i initialize controller in Bindings then it doesn't work
    /// That's why i have no way but this
    var controller = Get.put(QazaController());
    var profileController = Get.put(ProfileController());
    ThemeController themeController = Get.put(ThemeController());


    return Container(
      padding: EdgeInsets.only(top: 20, bottom: 20, left: 12, right: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: themeController.isDark.value
            ? AppColors.greyColor.withOpacity(0.5)
            : AppColors.grey300,
            width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 1,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [

              /// Prayer Icon
              Container(
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                  decoration: BoxDecoration(
                      color: progressColor?.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.fajrColor.withOpacity(0.1), width: 1)
                  ),
                  child: prayerIcon
              ),


              SizedBox(width: 10,),


              /// Which prayer and how many prayers left ( Fajr, 1023 PRAYERS LEFT )
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        prayerName,
                        style: GoogleFonts.inter(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: themeController.isDark.value
                                ? AppColors.grey100
                                : AppColors.darkOnBackgroundColor
                        )
                    ),

                    Text(
                      "${remainingQazaPrayers.toString()} PRAYERS LEFT",
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: themeController.isDark.value
                            ? AppColors.greyColor
                            : AppColors.grey400
                      )
                    )
                  ],
                ),
              ),



              /// Plus, Minus button and how many prayers already prayed ( - , 65 , + )
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(0),
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: themeController.isDark.value
                          ? AppColors.grey200.withOpacity(0.1)
                          : AppColors.grey100,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: IconButton(
                        onPressed: (){
                          controller.addOneQaza(prayerName);
                          HapticFeedback.lightImpact();
                          controller.saveDataIntoLocal();
                        },
                        icon: Icon(LucideIcons.minus, color: AppColors.grey400, size: 22,)
                    ),
                  ),

                  SizedBox(width: 5,),


                  Obx((){
                    return Text(
                        "${controller.alreadyPrayed(prayerName).toInt()}",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: themeController.isDark.value
                                ? AppColors.grey100
                                : AppColors.darkOnBackgroundColor
                        )
                    );
                  }),

                  SizedBox(width: 5,),



                  Container(
                    padding: EdgeInsets.all(0),
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: themeController.isDark.value
                          ? AppColors.primaryColor
                          : AppColors.emerald500,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: IconButton(
                        onPressed: (){

                          controller.prayedOneQaza(prayerName);
                          HapticFeedback.lightImpact();
                          controller.saveDataIntoLocal();
                          // Now check for milestones AFTER the increment
                          double currentPercent = controller.percentage();

                          // Check if we've hit a milestone (use range instead of exact match)
                          List<int> milestones = [10, 20, 30, 40, 50, 60, 75, 90, 100];

                          for (int milestone in milestones) {
                            // Check if we're at or just crossed the milestone
                            if (currentPercent == milestone) {
                              NotificationService().showNotification(
                                  id: 0,
                                  title: "Milestone Achieved 🥇",
                                  body: "You have achieved ${controller.currentBadge()} badge 🏆",
                                  payload: "/profile"
                              );
                              break; // Only show one notification at a time
                            }
                          }

                          String mileStone = controller.currentMilestone();
                          controller.user_box.put("currentMilestone", mileStone);

                          if(controller.isCompleted(prayerName)){
                            if(controller.isAllCompleted()){
                              Get.dialog(CustomDialog(context, controller));
                              return;
                            } else{
                              Get.dialog(CustomDialog(context, controller));
                            }
                          }
                        },
                        icon: Icon(LucideIcons.plus, color: AppColors.whiteColor, size: 22)
                    ),
                  ),

                ],
              )

            ],
          ),


          SizedBox(height: 15,),


          /// Progress text and progress percentage
          Row(
            children: [
              Text(
                  "PROGRESS",
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.greyColor,
                      fontWeight: FontWeight.bold
                  )
              ),

              Spacer(),

              Text(
                  "${((totalQazaPrayers - remainingQazaPrayers) / totalQazaPrayers * 100).toStringAsFixed(1)}%",
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.greyColor,
                      fontWeight: FontWeight.bold
                  )
              ),
            ],
          ),


          SizedBox(height: 5,),


          /// Progress Bar
          LinearProgressIndicator(
            value: ((totalQazaPrayers - remainingQazaPrayers) / totalQazaPrayers),
            backgroundColor: themeController.isDark.value
                ? AppColors.grey800
                : AppColors.grey200,
            valueColor: AlwaysStoppedAnimation<Color>(progressColor ?? AppColors.primaryColor),
            minHeight: 8,
            borderRadius: BorderRadius.circular(10),
          )

        ],
      ),
    );
  }






  Widget CustomDialog(context, controller){
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          Container(
            width: MediaQuery.of(context).size.width * 0.8,
            padding: EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                SizedBox(height: 50,),

                Text(
                  "Ma Sha Allah!",
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.slate900
                  ),
                ),

                SizedBox(height: 15,),


                Text(
                    "You have completed your all ${controller.isAllCompleted()?"the": prayerName} Qaza prayers. This is a tremendous spiritual achievement.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        color: AppColors.grey500
                    )
                ),

                SizedBox(height: 20,),



                Container(
                  decoration: BoxDecoration(
                    color: AppColors.emerald500.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                    child: Column(
                      children: [
                        Text(
                            '"Success is only by the help of Allah."',
                            style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryColor,
                            ),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 5,),

                        Text(
                            "ALHAMDULILLAH",
                            style: GoogleFonts.inter(
                                fontSize: 12,
                                color: AppColors.emerald500,
                                letterSpacing: 1,
                              fontWeight: FontWeight.bold
                            )
                        )
                      ],
                    ),
                  ),
                ),


                SizedBox(height: 25,),




                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  height: 55,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.slate900,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: (){
                        Get.back();
                      },
                      child: Text(
                          "May Allah Accept",
                          style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.whiteColor
                          )
                      )
                  ),
                ),


                SizedBox(height: 15,),


              ],
            ),
          ),
          Positioned(
              top: -MediaQuery.of(context).size.height * 0.20,
              child: Container(
                padding: EdgeInsets.all(20),
                height: 250,
                width: 250,
                child: Lottie.asset('assets/animations/trophy_animation.json', repeat: false),
              )
          )
        ],
      ),
    );
  }





}
