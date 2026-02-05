import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/modules/auth/controllers/firebase_auth.dart';

import '../../../services/sync_with_firebase.dart';
import '../../../theme/app_colors.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});
  @override
  Widget build(BuildContext context) {

    final controller = Get.put(SettingsController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Settings",
                style: GoogleFonts.inter(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.blackColor
                ),
              ),
        
              SizedBox(height: 20,),
        
              ///--------Account Profile--------///
              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.only(top: 6, bottom: 6),
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.emerald500.withOpacity(0.5)
                    )
                  ]
                ),
                child: ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.grey400.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12,),
                    ),
                    child: Icon(Icons.person, color: AppColors.greyColor, size: 20,),
                  ),
                  title: Text(
                    "Account Profile",
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF324154)
                    )
                  ),
                  trailing: Icon(LucideIcons.chevronRight, color: AppColors.grey400,),
        
                ),
              ),
              ///--------Account Profile--------///
        
              SizedBox(height: 10,),
        
              ///--------Prayer Notification--------///
              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.only(top: 6, bottom: 6),
                decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.emerald500.withOpacity(0.5)
                      )
                    ]
                ),
                child: ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.grey400.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12,),
                    ),
                    child: Icon(Icons.notifications, color: AppColors.greyColor, size: 20,),
                  ),
                  title: Text(
                      "Notifications",
                      style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF324154)
                      )
                  ),
                  trailing: SizedBox(
                    height: 15,
                    width: 15,
                    child: Transform.scale(
                      scale: 0.9,
                      child: Obx(() => Switch(
                        value: controller.toggleOn.value,
                        onChanged: (value) {
                          controller.setToggle(value);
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
              )),
              ///--------Prayer Notification--------///
        
        
              SizedBox(height: 10,),
        
        
              ///--------Reset Btn--------///
              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.only(top: 14, bottom: 14),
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
              ///--------Reset Btn--------///


              ElevatedButton(onPressed: (){
                controller.signOut();
                }, child: Text("Logout")),
        
        
              SizedBox(height: 20,),


              ///--------Sync Btn--------///
              Container(
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.emerald500.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 10,
                      offset: Offset(0, 10)
                    )
                  ]
                ),
                padding: const EdgeInsets.fromLTRB(15,15,15,15),
                margin: EdgeInsets.symmetric(horizontal: 10),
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
                                    fontWeight: FontWeight.w500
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
                        child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.emerald500,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)
                                )
                            ),
                            onPressed: () async { // On tap Function is hereeeeeeeeeeeeeee

                              if(controller.isLoggedIn == false) {
                                Get.snackbar("Error", "You are not logged in");
                                return;
                              }

                              controller.isSyncing.value = true;

                              try{
                                await SyncWithFirebase().uploadToFirestore();
                                controller.lastSyncedBox.put('last_sync', DateTime.now().toString());
                                controller.isSyncing.value = false;
                                controller.lastSyncTime.value = DateTime.now();

                              } catch (e){
                                print("Sync error: $e");
                              }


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
                    'assets/images/logo.png',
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
              )
        
        
        
        
        
            ],
          ),
        ),
      ),
    );
  }
}

