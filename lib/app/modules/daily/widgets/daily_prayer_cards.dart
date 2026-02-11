import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qaza_log/app/modules/qaza/controllers/qaza_controller.dart';
import 'package:qaza_log/app/services/notification_service.dart';
import 'package:qaza_log/app/theme/theme_controller.dart';
import '../../../theme/app_colors.dart';
import '../controllers/daily_controller.dart';

class DailyPrayerCards extends StatefulWidget {

  Icon prayerIcon;
  String prayerName;
  int index;
  final DailyController controller; // Add this

  DailyPrayerCards({
    super.key,
    required this.prayerIcon,
    required this.prayerName,
    required this.index,
    required this.controller, // Add this
  });
  @override
  State<StatefulWidget> createState() {
    return DailyPrayerCardsState();
  }
}

class DailyPrayerCardsState extends State<DailyPrayerCards>{

  late var controller = DailyController();
  late ThemeController themeController = Get.put(ThemeController());



  @override
  void initState() {
    super.initState();
    controller = DailyController();
    controller.onInit();
  }

  @override
  Widget build(BuildContext context) {

    return AnimatedBuilder(
        animation: controller.controller,
        builder: (_, _) {
          return SlideTransition(
            position: controller.slideAnimation,
            child: FadeTransition(
              opacity: controller.opacityAnimation,
              child: Transform.rotate(
                angle: controller.rotationAnimation.value,
                child: Card(
                    elevation: widget.index == 0 ? 10:0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(42),
                    ),
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.onSurface,
                        borderRadius: BorderRadius.circular(42),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16, right: 16, top: 18,bottom: 16),
                        child: Column(
                          children: [
                            SizedBox(height: 30,),
                            Container(
                                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 18),
                                decoration: BoxDecoration(
                                    color: widget.prayerIcon.color?.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: widget.prayerIcon.color!.withOpacity(0.1), width: 1)
                                ),
                                child: widget.prayerIcon,
                            ),

                            SizedBox(height: 15,),

                            Text(
                                widget.prayerName,
                                style: GoogleFonts.inter(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: themeController.isDark.value
                                      ? AppColors.grey100
                                      : AppColors.darkOnBackgroundColor,
                                )
                            ),

                            SizedBox(height: 10,),

                            Text(
                                "Did you perform your ${widget.prayerName} prayer\ntoday?",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: Colors.grey,
                                )
                            ),

                            Spacer(),

                            Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: (){
                                      controller.markMiss();
                                      print("DailyPrayerCompleted: ${widget.controller.dailyPrayerCompleted.value}");

                                      if(widget.prayerName == "Isha"){

                                        // Get current date for comparison
                                        String currentDate = widget.controller.previousPrayerDetailsMap["date"];

                                        // Find index of existing entry with same date
                                        int existingIndex = widget.controller.previousPrayerDetailsList.indexWhere(
                                                (map) => map['date'] == currentDate
                                        );

                                        if (existingIndex != -1) {
                                          // Replace existing map
                                          widget.controller.previousPrayerDetailsList[existingIndex] = widget.controller.previousPrayerDetailsMap;
                                        } else {
                                          // Add new map if date doesn't exist
                                          widget.controller.previousPrayerDetailsList.add(widget.controller.previousPrayerDetailsMap);
                                        }


                                        widget.controller.box.put("previousPrayerDetailsList", widget.controller.previousPrayerDetailsList);
                                        widget.controller.box.put("allLogComplete", true);
                                        widget.controller.allLogComplete.value = true;

                                      }

                                      widget.controller.dailyPrayers.add(0);
                                      widget.controller.box.put("dailyPrayersList", widget.controller.dailyPrayers);
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(vertical: 20),
                                      decoration: BoxDecoration(
                                          color: AppColors.grey50,
                                          borderRadius: BorderRadius.circular(25),
                                          border: Border.all(color: AppColors.grey200, width: 1)
                                      ),
                                      child: Column(
                                        children: [
                                          Icon(Icons.close, color: AppColors.grey400, size: 20,),
                                          SizedBox(height: 5,),
                                          Text("MISS", style: GoogleFonts.inter(
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.grey400
                                          ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                SizedBox(width: 10,),

                                Expanded(
                                  child: InkWell(
                                    onTap: (){
                                      controller.markDone();
                                      widget.controller.dailyPrayerCompleted.value++;
                                      widget.controller.box.put("dailyPrayerCompleted", widget.controller.dailyPrayerCompleted.value);
                                      print("DailyPrayerCompleted: ${widget.controller.dailyPrayerCompleted.value}");

                                      if(widget.prayerName == "Isha"){


                                        // Get current date for comparison
                                        String currentDate = widget.controller.previousPrayerDetailsMap["date"];

                                        // Find index of existing entry with same date
                                        int existingIndex = widget.controller.previousPrayerDetailsList.indexWhere(
                                                (map) => map['date'] == currentDate
                                        );

                                        if (existingIndex != -1) {
                                          // Replace existing map
                                          widget.controller.previousPrayerDetailsList[existingIndex] = widget.controller.previousPrayerDetailsMap;
                                        } else {
                                          // Add new map if date doesn't exist
                                          widget.controller.previousPrayerDetailsList.add(widget.controller.previousPrayerDetailsMap);
                                        }


                                        widget.controller.box.put("previousPrayerDetailsList", widget.controller.previousPrayerDetailsList);
                                        widget.controller.box.put("allLogComplete", true);
                                        widget.controller.allLogComplete.value = true;



                                        if( widget.controller.dailyPrayerCompleted.value == 5  && widget.controller.user_details.get("toggleOn")){
                                          print("DAILY: ${widget.controller.user_details.get("toggleOn")}");
                                          NotificationService().showNotification(id: 0, title: "Ma Sha Allah 🌟", body: "You have completed all of your prayers!", payload: "/daily");
                                        }
                                      }


                                      widget.controller.dailyPrayers.add(1);
                                      widget.controller.box.put("dailyPrayersList", widget.controller.dailyPrayers);
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(vertical: 20),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryColor,
                                        borderRadius: BorderRadius.circular(25),
                                        border: Border.all(color: AppColors.grey200, width: 1),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.emerald500.withOpacity(0.55), // glow color
                                            blurRadius: 12,   // softness
                                            spreadRadius: 0,  // glow size
                                            offset: const Offset(0, 6), // downward glow
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Icon(Icons.check, color: AppColors.whiteColor, size: 20,),
                                          SizedBox(height: 5,),
                                          Text("DONE", style: GoogleFonts.inter(
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.whiteColor
                                          ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    )
                ),
              ),
            ),);
        });
  }
}