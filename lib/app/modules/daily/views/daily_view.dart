import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/modules/daily/widgets/daily_prayer_cards.dart';
import 'package:qaza_log/app/modules/daily/widgets/previous_prayer_card.dart';
import 'package:qaza_log/app/utilities/bouncyTap.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/theme_controller.dart';
import '../controllers/daily_controller.dart';

class DailyView extends GetView<DailyController>{
  const DailyView({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(DailyController());
    ThemeController themeController = Get.put(ThemeController());



    final prayers = [
      ("Isha", LucideIcons.moon, AppColors.ishaColor),
      ("Maghrib", LucideIcons.sunset, AppColors.maghribColor),
      ("Asr", LucideIcons.sunDim, AppColors.asrColor),
      ("Dhuhr", LucideIcons.sun, AppColors.dhuhrColor),
      ("Fajr", LucideIcons.sunrise, AppColors.fajrColor),
    ];


    return Obx((){
      return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: controller.allLogComplete.value
              ? afterLogging(prayers, context, controller, themeController)
              : beforeLogging(prayers, controller, themeController)
      );
    });
  }




  ////////////////////////////////////////
  Widget beforeLogging(prayers, controller, themeController){
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 20),
      child: Column(
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      "Today's Prayers",
                      style: GoogleFonts.inter(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: themeController.isDark.value
                            ? AppColors.grey100
                            : AppColors.darkOnBackgroundColor,

                      )
                  ),

                  Text(
                      "SWIPE TO RECORD",
                      style: GoogleFonts.inter(
                          fontSize: 11,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold
                      )
                  )
                ],
              ),

              Spacer(),

              Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                      color: AppColors.emerald500.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Obx((){
                    return RichText(
                      text: TextSpan(
                          children: [
                            TextSpan(
                                text: controller.dailyPrayerCompleted.value.toString(),
                                style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.emerald500
                                )
                            ),

                            TextSpan(
                                text: "/",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.dhuhrColor
                                )
                            ),

                            TextSpan(
                                text: "5",
                                style: GoogleFonts.inter(
                                    color: AppColors.emerald500,
                                    fontWeight: FontWeight.bold
                                )
                            ),

                          ]
                      ),
                    );
                  })
              ),

            ],
          ),

          // Cards Section - Takes all remaining space
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {

                // Choose the starting index (0-4)
                int startIndex = controller.dailyPrayers.length; // Example: start from Asr (3rd element)

                // Create a reordered list starting from startIndex
                List<(String, IconData, Color)> reorderedPrayers = [];
                for (int i = startIndex; i < prayers.length; i++) {
                  reorderedPrayers.add(prayers[i]);
                }

                return Stack(
                  children: List.generate(reorderedPrayers.length, (index) {
                    return Positioned.fill(
                      child: DailyPrayerCards(
                        prayerIcon: Icon(
                          prayers[index].$2,
                          color: prayers[index].$3,
                          size: 40,
                        ),
                        index: index,
                        prayerName: prayers[index].$1,
                        controller: controller,
                      ),
                    );
                  }),
                );
              },
            ),
          ),




          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                  "SWIPE LEFT TO\nMISS",
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1
                  )
              ),

              SizedBox(width: 20,),

              Text(
                  "SWIPE RIGHT FOR\nDONE",
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1
                  )
              ),

            ],
          )
        ],
      ),
    );
  }
  ////////////////////////////////////////





  ////////////////////////////////////////
  Widget afterLogging(prayers, context, controller, themeController) {
    return SingleChildScrollView(
      controller: controller.scrollController,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.emerald500.withOpacity(0.2),
                ),
                child: Icon(
                  LucideIcons.trophy,
                  size: 55,
                  color: AppColors.primaryColor,)
              ),
            ),
      
            SizedBox(height: 16,),
      
            Text(
              "Today is Logged!",
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: themeController.isDark.value
                    ? AppColors.grey100
                    : AppColors.darkOnBackgroundColor,
              )
            ),
      
            SizedBox(height: 5,),
      
            Text(
              "May Allah accept your prayers. You've completed your daily tracker.",
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.grey,
              )
            ),
      
            SizedBox(height: 16,),
      
      
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                children: [
                  Flexible(
                    child: BouncyTap(
                      onTap: () {
                        controller.reLog();
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                            color: AppColors.emerald500.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.emerald500.withOpacity(0.1), width: 2)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.refresh, color: AppColors.primaryColor, size: 20,),

                            SizedBox(width: 10,),

                            Text(
                                "RE-LOG TODAY",
                                style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryColor
                                )
                            )
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 10,),



                  BouncyTap(
                    onTap: () {
                      scrollToHistorySection();
                    },
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                          color: AppColors.ishaColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.ishaColor.withOpacity(0.1), width: 2)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.history, color: AppColors.ishaColor, size: 20,),

                            SizedBox(width: 10,),

                            Text(
                                "HISTORY",
                                style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.ishaColor
                                )
                            )
                          ],
                        ),
                      ),
                    ),
                  )


                ],
              ),
            ),
      
      
            SizedBox(height: 24,),
      
      
      
      
            Container(
              key: controller.historySectionKey,
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.only(top: 6, bottom: 6),
              decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onSurface,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: themeController.isDark.value
                      ? AppColors.grey200.withOpacity(0.1)
                      :AppColors.grey200, width: 1)
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.greyColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(100)
                          ),
                          child: Icon(Icons.calendar_month, color: AppColors.greyColor, size: 20,),
                        ),
      
                        SizedBox(width: 10,),
      
                        Text(
                          "Today's Summary",
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: themeController.isDark.value
                                ? AppColors.grey100
                                : AppColors.darkOnBackgroundColor,
                          )
                        )
                      ],
                    ),
      
      
                    SizedBox(height: 10,),
      
      
                    GridView.builder(
                      itemCount: prayers.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemBuilder: (context, index){

                        List reversedNumbers = prayers.reversed.toList();

                        return Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: controller.dailyPrayers[index] == 1
                                ? AppColors.emerald500.withOpacity(0.1)
                                : AppColors.grey300.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: controller.dailyPrayers[index] == 1
                                ? AppColors.emerald500.withOpacity(0.1)
                                : AppColors.grey400.withOpacity(0.1),
                                width: 2
                            )
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(reversedNumbers[index].$2, color: controller.dailyPrayers[index] == 1
                                  ? AppColors.primaryColor
                                  : AppColors.grey400,
                                size: 20,
                              ),

                              SizedBox(height: 5,),

                              Text(reversedNumbers[index].$1, style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: controller.dailyPrayers[index] == 1
                                    ? AppColors.primaryColor
                                    : AppColors.grey400
                              ))

                            ],
                          )
                        );
                      }
                    ),
                  ],
                ),
              ),
            ),




            SizedBox(height: 24,),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                        color: AppColors.ishaColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12)
                    ),
                    child: Icon(
                      Icons.history,
                      color: AppColors.ishaColor.withOpacity(0.7), size: 18,
                    )
                  ),

                  SizedBox(width: 10,),

                  Text(
                    "Previous Logs",
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: themeController.isDark.value
                          ? AppColors.grey100
                          : AppColors.darkOnBackgroundColor,
                    )
                  ),

                  Spacer(),

                  Text(
                    "${controller.previousPrayerDetailsList.length} DAYS TRACKED",
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold
                    )
                  )
                ],
              ),
            ),



            SizedBox(height: 15,),



            ListView.builder(
              itemCount: controller.previousPrayerDetailsList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final reversedList = controller.previousPrayerDetailsList.reversed.toList();
                int completedPrayers = 0;
                for(int i = 0; i < reversedList[index]["completedPrayersList"].length; i++){
                  if(reversedList[index]["completedPrayersList"][i] == 1){
                    completedPrayers++;
                  }
                }
                if(index == 0){
                  controller.dailyPrayerCompleted.value = completedPrayers;
                }
                controller.previousPrayerDetailsList[index]["completedPrayers"] = "${completedPrayers}/5";
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10), // Add spacing between cards
                  child: BouncyTap(
                    onTap: () {
                      print("DailyPrayerCompleted: ${reversedList[index]["completedPrayers"]}");
                    },
                    child: PreviousPrayerCard(
                      index: index,
                      date: reversedList[index]["date"],
                      completedPrayers: "${completedPrayers}/5",
                      completedPrayersList: reversedList[index]["completedPrayersList"],
                    ),
                  ),
                );
              },
            )


          ],
        ),
      ),
    );
  }
  ////////////////////////////////////////




  void scrollToHistorySection() {
    // Wait for the next frame to ensure widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Find the context of the history section
      final context = controller.historySectionKey.currentContext;
      if (context != null) {
        // Scroll to the history section
        Scrollable.ensureVisible(
          context,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          alignment: 0.1, // Slightly below the top (0.0 = top, 1.0 = bottom)
        );
      }
    });
  }



}