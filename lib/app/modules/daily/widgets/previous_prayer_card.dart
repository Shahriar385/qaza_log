import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:qaza_log/app/theme/app_colors.dart';
import 'package:qaza_log/app/theme/theme_controller.dart';

class PreviousPrayerCard extends StatefulWidget{

  int index;
  String date;
  String completedPrayers;
  List<dynamic> completedPrayersList;

  PreviousPrayerCard({
    super.key,
    required this.index,
    required this.date,
    required this.completedPrayers,
    required this.completedPrayersList
  });


  @override
  State<StatefulWidget> createState() {
    return PreviousPrayerCardState();
  }
}

class PreviousPrayerCardState extends State<PreviousPrayerCard>{
  @override
  Widget build(BuildContext context) {

    ThemeController themeController = Get.put(ThemeController());

    return Container(
      padding: const EdgeInsets.all(16),

      // decoration: BoxDecoration(
      //     color: controller.dailyPrayers[index] == 1
      //         ? AppColors.emerald500.withOpacity(0.1)
      //         : AppColors.grey300.withOpacity(0.1),
      //     borderRadius: BorderRadius.circular(16),
      //     border: Border.all(color: controller.dailyPrayers[index] == 1
      //         ? AppColors.emerald500.withOpacity(0.1)
      //         : AppColors.grey400.withOpacity(0.1),
      //         width: 2
      //     )
      // ),
      decoration: BoxDecoration(
        color: widget.index == 0
            ? themeController.isDark.value
              ? AppColors.emerald500.withOpacity(0.1)
              : AppColors.emerald50
            : Theme.of(context).colorScheme.onSurface,
        border: widget.index == 0
            ? Border.all(color: AppColors.emerald500.withOpacity(0.1), width: 2)
            : Border.all(color: themeController.isDark.value
            ? AppColors.greyColor.withOpacity(0.5)
            : AppColors.grey300,
        width: 1),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.blackColor.withOpacity(0.1),
            blurRadius: 4,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  widget.index == 0? "Today":widget.date,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: widget.index == 0
                        ? AppColors.emerald500
                        : themeController.isDark.value
                        ? AppColors.grey100
                        : AppColors.darkOnBackgroundColor,
                  )
              ),
      
              Text(
                  "${widget.completedPrayers} COMPLETED",
                  style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold
                  )
              )
      
            ],
          ),
      
      
          Spacer(),

      // Row of 5 prayer indicators
          Row(
            children: List.generate(5, (index) {
              return Padding(
                padding: EdgeInsets.only(left: index > 0 ? 6 : 0),
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: widget.completedPrayersList[index] == 1
                        ? AppColors.emerald500
                        : AppColors.grey300,
                    shape: BoxShape.circle,
                  ),
                ),
              );
            }),
          )
      
        ],
      ),
    );
  }
}