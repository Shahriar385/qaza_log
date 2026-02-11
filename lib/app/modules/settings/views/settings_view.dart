import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/utilities/bouncyTap.dart';
import '../../../data/store_user_data.dart';
import '../../../dialogs/privacy_dialog_content.dart';
import '../../../dialogs/report_issue_dialog.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/theme_controller.dart';
import '../../launcher/controllers/launcher_controller.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});
  @override
  Widget build(BuildContext context) {

    final controller = Get.put(SettingsController());
    ThemeController themeController = Get.put(ThemeController());

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.onSurface,
        surfaceTintColor: AppColors.backgroundColor,
        elevation: 0,
        title: Text("Settings", style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: themeController.isDark.value
                ? AppColors.grey100
                : AppColors.darkOnBackgroundColor
        )),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.grey400 ), onPressed: () { Get.back(); },
        ),
        centerTitle: true,
        shadowColor: AppColors.emerald100,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                  "ACCOUNT",
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    color: AppColors.grey400,
                  )
              ),

              SizedBox(height: 10,),
        
              ///--------Account Profile--------///
              BouncyTap(
                onTap: () {
                  final launcherController = Get.find<LauncherController>();
                  launcherController.pageController.jumpToPage(3);
                  Get.back();
                },
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  padding: EdgeInsets.only(top: 14, bottom: 14),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.whiteColor.withOpacity(0.5)
                      )
                    ]
                  ),
                  child: ListTile(
                    leading: ClipOval(
                      child: controller.photoURL == ""
                        ? Icon(Icons.person, size: 40, color: themeController.isDark.value
                          ? AppColors.whiteColor
                          : AppColors.darkOnBackgroundColor,
                      )
                        :CachedNetworkImage(
                          key: UniqueKey(),
                          imageUrl: controller.photoURL,
                          placeholder: (context, url) => Icon(Icons.person, size: 40, color: themeController.isDark.value
                              ? AppColors.whiteColor
                              : AppColors.darkOnBackgroundColor,
                          )
                        ,)
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                        "${controller.displayName}",
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: themeController.isDark.value
                                ? AppColors.grey100
                                : AppColors.darkOnBackgroundColor
                        )),


                        Text(
                            "${controller.email}",
                            style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.grey400
                            )),
                      ],
                    ),
                    trailing: Icon(LucideIcons.chevronRight, color: AppColors.grey400,),

                  ),
                ),
              ),
              ///--------Account Profile--------///
        
              SizedBox(height: 25,),
              
              Text(
                "PREFERENCES",
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.grey400,
                  letterSpacing: 1
                )
              ),

              SizedBox(height: 10,),
        
              ///--------Prayer Notification--------///
              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.only(top: 6, bottom: 6),
                decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.emerald500.withOpacity(0.5)
                      )
                    ]
                ),
                child: Column(
                  children: [

                    ListTile(
                      contentPadding: EdgeInsets.only(top: 5, bottom: 5, left: 15, right: 15),
                      leading: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.ishaColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12,),
                        ),
                        child: Icon(Icons.notifications, color: AppColors.ishaColor, size: 20,),
                      ),
                      title: Text(
                          "Notifications",
                          style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: themeController.isDark.value
                                  ? AppColors.grey100
                                  : AppColors.darkOnBackgroundColor
                          )
                      ),
                      trailing: Transform.scale(
                        scale: 0.9,
                        child: Obx(() => Switch(
                          value: controller.toggleOn.value,
                          onChanged: (value) {
                            controller.setToggle(value);
                            controller.user_details.put("toggleOn", value);
                          },
                          activeColor: AppColors.emerald50,
                          activeTrackColor: AppColors.emerald500,
                          inactiveThumbColor: AppColors.grey400,
                          inactiveTrackColor: AppColors.grey200,
                          padding: EdgeInsets.all(0),
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,

                        ),
                      ),
                                            ),
                                  ),

                    SizedBox(width: MediaQuery.of(context).size.width-70, height: 1, child: Divider(color: themeController.isDark.value
                        ? AppColors.grey800
                        : AppColors.grey100,)),

                    BouncyTap(
                      onTap: () {  },
                      child: ListTile(
                        contentPadding: EdgeInsets.only(top: 5, bottom: 5, left: 15, right: 15),
                        leading: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.fajrColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12,),
                          ),
                          child: Icon(LucideIcons.goal, color: AppColors.fajrColor, size: 20,),
                        ),
                        title: Text(
                            "Daily Qaza Goal",
                            style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: themeController.isDark.value
                                    ? AppColors.grey100
                                    : AppColors.darkOnBackgroundColor
                            )
                        ),
                        trailing: Padding(
                          padding: const EdgeInsets.only(left: 14.0),
                          child: Text(
                            "3 / Day",
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.grey400
                            )
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: MediaQuery.of(context).size.width-70, height: 1, child: Divider(color: themeController.isDark.value
                        ? AppColors.grey800
                        : AppColors.grey100,)),

                    BouncyTap(
                      onTap: () {  },
                      child: ListTile(
                        contentPadding: EdgeInsets.only(top: 5, bottom: 5, left: 15, right: 15),
                        leading: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.emerald500.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12,),
                          ),
                          child: Icon(Icons.language, color: AppColors.emerald500, size: 20,),
                        ),
                        title: Text(
                            "Language",
                            style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: themeController.isDark.value
                                    ? AppColors.grey100
                                    : AppColors.darkOnBackgroundColor
                            )
                        ),
                        trailing: Text(
                          "English",
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.grey400
                          )
                        ),
                      ),
                    ),
                  ],
                )),
              ///--------Prayer Notification--------///


              SizedBox(height: 25,),

              Text(
                  "DATA & SECURITY",
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.grey400,
                      letterSpacing: 1
                  )
              ),

              SizedBox(height: 10,),
        
        
              ///--------Reset Btn--------///
              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.only(top: 6, bottom: 6),
                decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.emerald500.withOpacity(0.5)
                      )
                    ]
                ),
                child: Column(
                  children: [

                    BouncyTap(
                      onTap: () {
                        showPrivacyDialog();
                      },
                      child: ListTile(
                        contentPadding: EdgeInsets.only(top: 5, bottom: 5, left: 15, right: 15),
                        leading: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.greyColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12,),
                          ),
                          child: Icon(Icons.privacy_tip_rounded, color: AppColors.greyColor, size: 20,),
                        ),
                        title: Text(
                            "Privacy Policy",
                            style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: themeController.isDark.value
                                    ? AppColors.grey100
                                    : AppColors.darkOnBackgroundColor
                            )
                        ),
                        trailing: Icon(Icons.arrow_forward_ios_sharp, color: AppColors.grey400, size: 15,),
                      ),
                    ),

                    SizedBox(width: MediaQuery.of(context).size.width-70, height: 1, child: Divider(color: themeController.isDark.value
                        ? AppColors.grey800
                        : AppColors.grey100,)),

                    BouncyTap(
                      onTap: () {
                        controller.backupData();
                      },
                      child: ListTile(
                        contentPadding: EdgeInsets.only(top: 5, bottom: 5, left: 15, right: 15),
                        leading: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12,),
                          ),
                          child: Icon(LucideIcons.upload, color: Colors.red, size: 20,),
                        ),
                        title: Text(
                            "Export My Data",
                            style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: themeController.isDark.value
                                    ? AppColors.grey100
                                    : AppColors.darkOnBackgroundColor
                            )
                        ),
                        trailing: Icon(Icons.arrow_forward_ios_sharp, color: AppColors.grey400, size: 15,),
                      ),
                    ),

                    SizedBox(width: MediaQuery.of(context).size.width-70, height: 1, child: Divider(color: themeController.isDark.value
                        ? AppColors.grey800
                        : AppColors.grey100,)),

                    BouncyTap(
                      onTap: () {
                        controller.restoreData();
                      },
                      child: ListTile(
                        contentPadding: EdgeInsets.only(top: 5, bottom: 5, left: 15, right: 15),
                        leading: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12,),
                          ),
                          child: Icon(LucideIcons.download, color: Colors.green, size: 20,),
                        ),
                        title: Text(
                            "Import My Data",
                            style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: themeController.isDark.value
                                    ? AppColors.grey100
                                    : AppColors.darkOnBackgroundColor
                            )
                        ),
                        trailing: Icon(Icons.arrow_forward_ios_sharp, color: AppColors.grey400, size: 15,),
                      ),
                    ),

                    SizedBox(width: MediaQuery.of(context).size.width-70, height: 1, child: Divider(color: themeController.isDark.value
                        ? AppColors.grey800
                        : AppColors.grey100,)),

                    SizedBox(height: 10,),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.only(top: 12, bottom: 12),
                        decoration: BoxDecoration(
                            color: AppColors.maghribColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.maghribColor.withOpacity(0.1), width: 1)
                        ),
                        child: Center(
                          child: Text(
                            "Reset Data",
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.maghribColor.withAlpha(500)
                            )
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 10,),
                  ],
                ),
              ),


              SizedBox(height: 20,),


              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.only(top: 6, bottom: 6),
                decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.emerald500.withOpacity(0.5)
                      )
                    ]
                ),
                child: Column(
                  children: [

                    BouncyTap(
                      onTap: () {
                        showReportDialog(context);
                      },
                      child: ListTile(
                        contentPadding: EdgeInsets.only(top: 5, bottom: 5, left: 15, right: 15),
                        leading: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12,),
                          ),
                          child: Icon(Icons.report, color: AppColors.primaryColor, size: 20,),
                        ),
                        title: Text(
                            "Report a Problem",
                            style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: themeController.isDark.value
                                    ? AppColors.grey100
                                    : AppColors.darkOnBackgroundColor

                            )
                        ),
                      ),
                    ),

                  ],
                ),
              ),
              ///--------Reset Btn--------///


              SizedBox(height: 20,),


              ///--------Sync Btn--------///
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onSurface,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color:themeController.isDark.value
                          ? AppColors.grey800
                          : AppColors.emerald500.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 10,
                      offset: Offset(0, 10)
                    )
                  ]
                ),
                padding: const EdgeInsets.fromLTRB(15,15,15,15),
                width: double.infinity,
                child: Column(
                  children: [
                    Row(
                      children: [
        
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                "Cloud Sync",
                                style: GoogleFonts.outfit(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w500,
                                    color: themeController.isDark.value
                                        ? AppColors.grey100
                                        : AppColors.darkOnBackgroundColor
                                )
                            ),
                            Obx(() {
                              return Text(
                                "Last synced: ${controller.getTimeAgo()}",
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              );
                            }),
                          ],
                        ),
        
        
                        Spacer(),
        
                        Container(
                            height: 10,
                            width: 10,
                            decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.7),
                                borderRadius: BorderRadius.circular(30)
                            )
                        )
                      ],
                    ),
        
                    SizedBox(height: 10,),


                    Obx((){
                      return SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.emerald500,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)
                                )
                            ),
                            onPressed: () async { // On tap Function is hereeeeeeeeeeeeeee

                              await StoreUserData().syncUserDataToCloud(controller.user_details.get('user_details')['uid']);

                            },
                            child: controller.isSyncing.value
                                ? CircularProgressIndicator(color: Colors.white,)
                                : Text(
                                "Sync Now",
                                style: GoogleFonts.outfit(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white
                                ))
                        ),
                      );
                    })

                  ],
                ),
              ),
              ///--------Sync Btn--------///


              SizedBox(height: 20,),
        
        
        
              Center(
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/qaza_log_logo.jpg',
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
        
        
              SizedBox(height: 10,),
        
        
              Center(
                child: Text(
                  "Qaza Log",
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
        
              Center(
                child: Text(
                  "Version 1.0.0",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey
                  )
                ),
              ),
        
        

              SizedBox(height: 20,)
        
        
            ],
          ),
        ),
      ),
    );
  }






  void showPrivacyDialog() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: PrivacyDialogContent(),
      ),
      barrierDismissible: false,
    );
  }





  Future<void> showReportDialog(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: ReportIssueDialog(),
      ),
    );
  }



}

