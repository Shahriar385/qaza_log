import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qaza_log/app/theme/app_colors.dart';
import 'package:timeline_tile/timeline_tile.dart';

import '../../../theme/theme_controller.dart';

class BadgeTimelineTile extends StatelessWidget {
  final bool isFirst;
  final bool isLast;
  final bool isPast;
  final IconData icon;
  final String badgeText;
  final String badgeDescription;
  final int requiredInPercent;
  const BadgeTimelineTile({
    super.key,
    required this.isFirst,
    required this.isLast,
    required this.isPast,
    required this.icon,
    this.badgeText = "",
    this.badgeDescription = "",
    this.requiredInPercent = 0
  });

  @override
  Widget build(BuildContext context) {

    ThemeController themeController = Get.put(ThemeController());

    return SizedBox(
      height: 200,
      child: TimelineTile(
        alignment: TimelineAlign.manual,
        lineXY: 0.15,
        isFirst: isFirst,
        isLast: isLast,
        beforeLineStyle: LineStyle(color: isPast? AppColors.primaryColor: themeController.isDark.value
            ? AppColors.darkBackgroundColor
            : AppColors.grey200,),
        indicatorStyle: IndicatorStyle(
          width: 45,
          height: 45,
          indicator: Container(
            decoration: BoxDecoration(
              color: isPast? AppColors.emerald500: themeController.isDark.value
                  ? AppColors.darkOnBackgroundColor
                  : AppColors.grey100,
              shape: BoxShape.circle,
              border: Border.all(color: !isPast? themeController.isDark.value
                  ? AppColors.grey500
                  : AppColors.grey200: Colors.transparent, width: 1),
              boxShadow: [
                BoxShadow(
                  color: isPast? AppColors.emerald500.withOpacity(0.6): AppColors.grey400.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 10
                )
              ],
            ),
            child: Icon(icon, color: AppColors.whiteColor, size: 30,),
          ),
        ),

        endChild: Container(
          color: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  badgeText,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: !isPast? themeController.isDark.value
                        ? AppColors.grey600
                        : AppColors.grey200
                        : themeController.isDark.value
                        ? AppColors.whiteColor
                        : AppColors.slate900,
                    letterSpacing: 1
                  )
                ),

                SizedBox(height: 5,),



                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: !isPast? themeController.isDark.value
                            ? AppColors.grey800
                            : AppColors.grey100
                            : AppColors.dhuhrColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: Text(
                        "$requiredInPercent% REQUIRED",
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: !isPast? themeController.isDark.value
                              ? AppColors.grey700
                              : AppColors.grey200

                              :AppColors.asrColor
                        )
                      ),
                    ),

                    SizedBox(width: 10,),

                    Text(
                        isPast? "ACHIEVED":"",
                        style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor
                        )
                    ),
                  ],
                ),



                SizedBox(height: 5,),



                Text(
                  badgeDescription,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: !isPast? themeController.isDark.value
                        ? AppColors.grey700
                        : AppColors.grey200
                        :AppColors.slate400,
                  )
                )


              ],
            ),
          ),
        ),

      ),
    );
  }
}
