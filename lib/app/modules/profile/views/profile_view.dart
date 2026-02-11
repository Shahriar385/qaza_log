import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/modules/profile/widgets/all_timeline_tile.dart';
import 'package:qaza_log/app/theme/app_colors.dart';
import 'package:qaza_log/app/utilities/bouncyTap.dart';
import '../../../theme/theme_controller.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});
  @override
  Widget build(BuildContext context) {

    final controller = Get.put(ProfileController());
    ThemeController themeController = Get.put(ThemeController());


    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: RefreshIndicator(
        color: AppColors.emerald500,
        backgroundColor: AppColors.slate900,
        onRefresh: () async {
          controller.onRefresh();
        },
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: SingleChildScrollView(
            child: Column(
              children: [

                SizedBox(height: 40,),

                Container(
                  height: 200,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.onSurface,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                            color:themeController.isDark.value
                                ? AppColors.grey600.withOpacity(0.1)
                                : AppColors.emerald500.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 10,
                            offset: Offset(0, 10)
                        )
                      ]
                  ),
                  child: Stack(
                    alignment: Alignment.topCenter,
                    clipBehavior: Clip.none,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 70,
                            decoration: BoxDecoration(
                                color: AppColors.witrColor,
                                borderRadius: BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32))
                            ),
                          ),


                          SizedBox(height: 30,),

                          Text(
                              controller.name  ?? "Guest",
                              style: GoogleFonts.inter(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600,
                                  color: themeController.isDark.value
                                      ? AppColors.grey100
                                      : AppColors.darkOnBackgroundColor
                              )
                          ),

                          Text(
                              controller.email  ?? "No email assigned",
                              style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.slate500
                              )
                          ),
                        ],
                      ),

                      Positioned(
                          top: -MediaQuery.of(context).size.height*0.03,
                          child: ClipOval(
                              child: controller.photoUrl == ""
                                  ? Container(
                                  height: 100,
                                  width: 100,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                      color: AppColors.whiteColor.withOpacity(0.8),
                                      borderRadius: BorderRadius.circular(100)
                                  ),
                                  child: Icon(Icons.person, size: 80,))
                                  :CachedNetworkImage(key: UniqueKey(), imageUrl: controller.photoUrl, placeholder: (context, url) => Icon(Icons.person, size: 80,),)

                          )
                      ),


                      Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            height: 70,
                            width: 50,
                            decoration: BoxDecoration(
                                color: AppColors.blackColor.withOpacity(0.2),
                                borderRadius: BorderRadius.only(topRight: Radius.circular(32))
                            ),
                            child: IconButton(color: AppColors.whiteColor, onPressed: () {
                              controller.settingsController.signOut(context);
                            }, icon: Icon(Icons.exit_to_app, size: 25), tooltip: "LogOut",),
                          )
                      )
                    ],
                  ),
                ),

                SizedBox(height: 20,),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                          decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.onSurface,
                              borderRadius: BorderRadius.circular(32),
                              border: Border.all(color: AppColors.asrColor.withOpacity(0.5), width: 1)
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Icon(LucideIcons.calculator, color: AppColors.grey400.withOpacity(0.1), size: 80,)
                              ),
                              Padding(
                                padding: EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                          color: AppColors.asrColor.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(100)
                                      ),
                                      child: Icon(LucideIcons.calculator, color: AppColors.asrColor, size: 20,),
                                    ),

                                    SizedBox(height: 14,),

                                    Text(
                                        "TOTAL QAZA",
                                        style: GoogleFonts.inter(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.grey400
                                        )
                                    ),

                                    SizedBox(height: 1,),

                                    Obx((){
                                      return Text(
                                          controller.totalQazaNamaz.value.toInt().toString(),
                                          style: GoogleFonts.inter(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                              color: themeController.isDark.value
                                                  ? AppColors.grey100
                                                  : AppColors.darkOnBackgroundColor
                                          )
                                      );
                                    })
                                  ],
                                ),
                              ),
                            ],
                          )
                      ),
                    ),


                    SizedBox(width: 10,),


                    Expanded(
                      child: Container(
                          decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.onSurface,
                              borderRadius: BorderRadius.circular(32),
                              border: Border.all(color: AppColors.primaryColor.withOpacity(0.5), width: 1)
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Icon(LucideIcons.medal, color: AppColors.grey400.withOpacity(0.1), size: 80,)
                              ),
                              Padding(
                                padding: EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                          color: AppColors.emerald500.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(100)
                                      ),
                                      child: Icon(LucideIcons.medal, color: AppColors.primaryColor, size: 20,),
                                    ),

                                    SizedBox(height: 14,),

                                    Text(
                                        "COMPLETED",
                                        style: GoogleFonts.inter(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.grey400
                                        )
                                    ),

                                    SizedBox(height: 1,),

                                    Obx((){
                                      return Text(
                                          (controller.totalQazaNamaz.value - controller.remainingPrayers.value).toInt().toString(),
                                          style: GoogleFonts.inter(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.primaryColor
                                          )
                                      );
                                    })
                                  ],
                                ),
                              ),
                            ],
                          )
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20,),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                          decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.onSurface,
                              borderRadius: BorderRadius.circular(32),
                              border: Border.all(color: AppColors.maghribColor.withOpacity(0.5), width: 1)
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Icon(LucideIcons.history, color: AppColors.grey400.withOpacity(0.1), size: 80,)
                              ),
                              Padding(
                                padding: EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                          color: AppColors.maghribColor.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(100)
                                      ),
                                      child: Icon(LucideIcons.history, color: AppColors.maghribColor, size: 20,),
                                    ),

                                    SizedBox(height: 14,),

                                    Text(
                                        "REMAINING" ,
                                        style: GoogleFonts.inter(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.grey400
                                        )
                                    ),

                                    SizedBox(height: 1,),

                                    Obx((){
                                      return Text(
                                          controller.remainingPrayers.value.toInt().toString(),
                                          style: GoogleFonts.inter(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.maghribColor
                                          )
                                      );
                                    })
                                  ],
                                ),
                              ),
                            ],
                          )
                      ),
                    ),


                    SizedBox(width: 10,),


                    Expanded(
                      child: Container(

                          decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.onSurface,
                              borderRadius: BorderRadius.circular(32),
                              border: Border.all(color: AppColors.ishaColor.withOpacity(0.5), width: 1)
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                  top: -10,
                                  right: -10,
                                  child: Icon(Icons.local_fire_department, color: AppColors.grey400.withOpacity(0.1), size: 90,)
                              ),
                              Padding(
                                padding: EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                          color: AppColors.ishaColor.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(100)
                                      ),
                                      child: Icon(Icons.local_fire_department, color: AppColors.ishaColor, size: 20,),
                                    ),

                                    SizedBox(height: 14,),

                                    Text(
                                        "DAILY STREAK",
                                        style: GoogleFonts.inter(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.grey400
                                        )
                                    ),

                                    SizedBox(height: 1,),

                                    Text(
                                        controller.dailyStreak.value.toString(),
                                        style: GoogleFonts.inter(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.ishaColor
                                        )
                                    )
                                  ],
                                ),
                              ),
                            ],
                          )
                      ),
                    ),
                  ],
                ),


                SizedBox(height: 20,),


                BouncyTap(
                  onTap: () {
                    controller.onRefresh();
                    ShowBadgesDialog(themeController, context);
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.slate900,
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  "Spiritual Growth",
                                  style: GoogleFonts.inter(
                                      fontSize:
                                      18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.whiteColor
                                  )
                              ),

                              SizedBox(height: 3,),


                              Padding(
                                padding: const EdgeInsets.only(right: 100),
                                child: Text(
                                    "Consistency is the key to success.",
                                    style: GoogleFonts.inter(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.whiteColor.withOpacity(0.7)
                                    )
                                ),
                              ),


                              SizedBox(height: 20,),

                              Row(
                                children: [
                                  Text(
                                      "LEVEL",
                                      style: GoogleFonts.inter(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.whiteColor.withOpacity(0.7)
                                      )
                                  ),

                                  Spacer(),

                                  Text(
                                      "3%",
                                      style: GoogleFonts.inter(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.emerald500
                                      )
                                  )
                                ],
                              ),

                              SizedBox(height: 12,),

                              LinearProgressIndicator(
                                value: 0.3,
                                backgroundColor: AppColors.whiteColor.withOpacity(0.2),
                                color: AppColors.emerald500,
                                borderRadius: BorderRadius.circular(100),
                                minHeight: 15,
                              ),


                              SizedBox(height: 20,),

                              Center(
                                child: Text(
                                  "2135 more prayers to unlock 'Diligent Servant' badge",
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.whiteColor.withOpacity(0.7),
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              )

                            ],
                          ),
                        ),


                        Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                  color: AppColors.emerald500.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(color: AppColors.emerald500.withOpacity(0.5), width: 1)
                              ),
                              child: Text(
                                  "RANK: SERVANT",
                                  style: GoogleFonts.inter(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.emerald500
                                  )
                              ),
                            )),


                        Positioned(
                            bottom: 0,
                            right: 0,
                            child: Transform.rotate(
                                angle: 0.4,
                                child: Icon(LucideIcons.trophy, color: AppColors.whiteColor.withOpacity(0.1), size: 120,))
                        )
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20,),


              ],
            ),
          ),
        ),
      )
    );
  }









  void ShowBadgesDialog(themeController, context) {
    Get.dialog(
      Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        backgroundColor: AppColors.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(52),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [

            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Positioned(
                  top: 0,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 35, vertical: 25),
                    width: MediaQuery.of(Get.context!).size.width,
                    decoration: BoxDecoration(
                        color: AppColors.darkBackgroundColor,
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(52), topRight: Radius.circular(52))
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              "Spirit Ranks",
                              style: GoogleFonts.inter(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.whiteColor
                              ),
                            ),

                            SizedBox(width: 15,),

                            Icon(LucideIcons.sparkle, color: AppColors.emerald500, )
                          ],
                        ),


                        Text(
                            "Your journey from Seeker to Al-Kamil is a testament to your faith.",
                            style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.whiteColor.withOpacity(0.7)
                            )
                        ),

                        SizedBox(height: 15,),

                        Row(
                          children: [
                            Text(
                                "YOUR CURRENT MASTERY",
                                style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.whiteColor.withOpacity(0.7)
                                )
                            ),

                            Spacer(),

                            Padding(
                              padding: const EdgeInsets.only(bottom: 5.0),
                              child: Text(
                                  "${(((controller.totalQazaNamaz.value - controller.remainingPrayers.value) / controller.totalQazaNamaz.value) * 100).toStringAsFixed(1)}%",
                                  style: GoogleFonts.inter(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.emerald500
                                  )
                              ),
                            )
                          ],
                        ),



                        LinearProgressIndicator(
                          value: controller.totalQazaNamaz > 0
                              ? (controller.totalQazaNamaz.value - controller.remainingPrayers.value) / controller.totalQazaNamaz.value
                              : 0,
                          backgroundColor: AppColors.whiteColor.withOpacity(0.2),
                          color: AppColors.emerald500,
                          borderRadius: BorderRadius.circular(100),
                          minHeight: 5,
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 0,),


                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: themeController.isDark.value
                          ? AppColors.darkOnBackgroundColor
                          : AppColors.whiteColor,
                      borderRadius: BorderRadius.only(bottomLeft: Radius.circular(52), bottomRight: Radius.circular(52)),

                    ),
                    child: SingleChildScrollView(
                      child: AllTimelineTime(),
                    ),
                  ),
                ),

              ],
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: MediaQuery.of(Get.context!).size.height*0.2,
                padding: EdgeInsets.only(left: 20, right: 0),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(52), bottomRight: Radius.circular(52)),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.grey400.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 5
                    )
                  ]
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.grey400.withOpacity(0.3),
                            spreadRadius: 1,
                            blurRadius: 10
                          )
                        ]
                      ),
                      child: Icon(LucideIcons.trophy, color: AppColors.dhuhrColor, size: 35,),
                    ),

                    SizedBox(width: 10,),

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "CURRENT SPIRITUAL STANDING",
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: themeController.isDark.value
                                    ? AppColors.grey600
                                    : AppColors.grey400
                              )
                            ),

                            SizedBox(height: 5,),

                            Text(
                              controller.currentBadge().toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                                color: themeController.isDark.value
                                    ? AppColors.grey100
                                    : AppColors.darkOnBackgroundColor
                              ),

                            )
                          ],
                        ),
                      ),
                    )

                  ],
                ),
              )
            ),

            Positioned(
                top: -10,
                right: -4,
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.asrColor,
                      borderRadius: BorderRadius.circular(100)
                  ),
                  child: IconButton(
                      onPressed: (){
                        Get.back();
                      },
                      icon: Icon(Icons.close, color: AppColors.whiteColor,)),
                )
            ),


            Positioned(
                top: 30,
                right: 0,
                child: Transform.rotate(
                    angle: 0.4,
                    child: Icon(LucideIcons.trophy, color: AppColors.whiteColor.withOpacity(0.1), size: 120,))
            )


          ],
        )
        ),
      barrierDismissible: true,
    );
  }






}
