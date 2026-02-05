import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/modules/daily/views/daily_prayer_cards.dart';
import '../../../theme/app_colors.dart';
import '../controllers/daily_controller.dart';

class DailyView extends GetView<DailyController>{
  const DailyView({super.key});
  @override
  Widget build(BuildContext context) {

    final controller = Get.put(DailyController());


    final prayers = [
      ("Isha", LucideIcons.moon, AppColors.ishaColor),
      ("Maghrib", LucideIcons.sunset, AppColors.maghribColor),
      ("Asr", LucideIcons.sunDim, AppColors.asrColor),
      ("Dhuhr", LucideIcons.sunDim, AppColors.dhuhrColor),
      ("Fajr", LucideIcons.sunrise, AppColors.fajrColor),
    ];


    return Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: Padding(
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
                      child: RichText(
                          text: TextSpan(
                              children: [
                                TextSpan(
                                    text: "1",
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
                          )
                      )
                  ),

                ],
              ),

              Flexible(
                child: Stack(
                  children: List.generate(prayers.length, (index) {
                    return AnimatedPositioned(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      top: index * 10.0,
                      left: 0,
                      right: 0,
                      height: 400,
                      child: DailyPrayerCards(
                        prayerIcon: Icon(
                          prayers[index].$2,
                          color: prayers[index].$3,
                          size: 40,
                        ),
                        prayerName: prayers[index].$1,
                      ),
                    );
                  }),
                ),
              ),




              // Flexible(
              //   child: Stack(
              //     children: [
              //
              //       DailyPrayerCards(
              //         prayerIcon: Icon(
              //           LucideIcons.moon,
              //           color: AppColors.ishaColor,
              //           size: 40,
              //         ),
              //         prayerName: "Isha",
              //       ),
              //
              //
              //
              //       DailyPrayerCards(
              //         prayerIcon: Icon(
              //           LucideIcons.sunset,
              //           color: AppColors.maghribColor,
              //           size: 40,
              //         ),
              //         prayerName: "Maghrib",
              //       ),
              //
              //
              //       DailyPrayerCards(
              //         prayerIcon: Icon(
              //           LucideIcons.sunDim,
              //           color: AppColors.asrColor,
              //           size: 40,
              //         ),
              //         prayerName: "Asr",
              //       ),
              //
              //       DailyPrayerCards(
              //         prayerIcon: Icon(
              //           LucideIcons.sunDim,
              //           color: AppColors.dhuhrColor,
              //           size: 40,
              //         ),
              //         prayerName: "Dhuhr",
              //       ),
              //
              //
              //       DailyPrayerCards(
              //         prayerIcon: Icon(
              //           LucideIcons.sunrise,
              //           color: AppColors.fajrColor,
              //           size: 40,
              //         ),
              //         prayerName: "Fajr",
              //       ),
              //
              //
              //
              //     ],
              //   ),
              // ),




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
                  SizedBox(width: 10,),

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
        )
    );
  }
}
