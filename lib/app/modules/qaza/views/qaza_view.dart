import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/modules/qaza/widgets/qaza_prayer_card.dart';
import 'package:qaza_log/app/theme/app_colors.dart';
import '../controllers/qaza_controller.dart';


class QazaView extends GetView<QazaController> {
  const QazaView({super.key});

  @override
  Widget build(BuildContext context) {


    QazaController controller = Get.put(QazaController());

    return Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
              child:Obx((){
                return  controller.qazaCalculated.value
                    ? AfterQazaCalculation(context)
                    : BeforeQazaCalculation(context);
              })
          ),
        )
    );
  }


  /// Before calculating the qaza namaz
  Column BeforeQazaCalculation(context){
    return Column(
      children: [

        /// Headline ( Qaza Tracker )
        Row(
          children: [
            Text(
              "Qaza Tracker",
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),

          ],
        ),


        SizedBox(height: 20,),


        /// The whole design of the card ///
        DottedBorder(
          options: RoundedRectDottedBorderOptions(
            dashPattern: [5, 3],
            strokeWidth: 1,
            color: AppColors.grey300,
            borderPadding: EdgeInsets.all(0), radius: Radius.circular(20),
          ),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(  // Main content
              children: [
                Icon(LucideIcons.circleAlert, size: 45, color: AppColors.grey300),
                SizedBox(height: 10,),
                Text(
                    "No Qaza Defined",
                    style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.blackColor
                    )
                ),

                SizedBox(height: 10,),

                Text(
                    "Use the calculator to estimate how many missed prayers you need to complete.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                        fontSize: 12,
                        color: AppColors.greyColor
                    )
                ),

                SizedBox(height: 20,),


                InkWell(
                  onTap: (){
                    QazaCalculateDialog(context);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.emerald500.withOpacity(0.55), // glow color
                          blurRadius: 30,   // softness
                          spreadRadius: 2,  // glow size
                          offset: const Offset(0, 10), // downward glow
                        ),
                      ],
                    ),
                    child: Text(
                        "Calculate Now",
                        style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.whiteColor
                        )
                    ),
                  ),
                ),
              ],
            ),
          ),
        )


      ],
    );
  }





  /// After calculating the qaza namaz
  Column AfterQazaCalculation(context) {
    return Column(
      children: [


        /// Headline ( Qaza Tracker with Reset button )
        Row(
          children: [
            Text(            // Headline
              "Qaza Tracker",
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Spacer(),

            InkWell(     // Reset Button
              onTap: (){
                QazaCalculateDialog(context);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.emerald500.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  children: [
                    Icon(Icons.calculate_outlined, size: 14, color: AppColors.witrColor.withAlpha(500),),
                    Text(
                        "Reset Calc",
                        style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.witrColor.withAlpha(500)
                        )
                    )
                  ],
                ),
              ),
            )
          ],
        ),


        SizedBox(height: 20,),


        /// Fajr Prayer Card
        QazaPrayerCard(
          prayerIcon: Icon(LucideIcons.sunrise, color: AppColors.fajrColor, size: 20,),
          prayerName: "Fajr",
          remainingQazaPrayers: safeToInt(controller.remainingFajrPrayers.value),
          totalQazaPrayers: safeToInt(controller.totalFajrPrayers),
          progressColor: AppColors.fajrColor,
        ),

        SizedBox(height: 12,),


        /// Dhuhr Prayer Card
        QazaPrayerCard(
          prayerIcon: Icon(LucideIcons.sun, color: AppColors.dhuhrColor, size: 20,),
          prayerName: "Dhuhr",
          remainingQazaPrayers: safeToInt(controller.remainingDhuhrPrayers.value),
          totalQazaPrayers: safeToInt(controller.totalDhuhrPrayers),
          progressColor: AppColors.dhuhrColor,
        ),

        SizedBox(height: 12,),


        /// Asr Prayer Card
        QazaPrayerCard(
          prayerIcon: Icon(LucideIcons.sunDim, color: AppColors.asrColor, size: 20,),
          prayerName: "Asr",
          remainingQazaPrayers: safeToInt(controller.remainingAsrPrayers.value),
          totalQazaPrayers: safeToInt(controller.totalAsrPrayers),
          progressColor: AppColors.asrColor,
        ),

        SizedBox(height: 12,),


        /// Maghrib Prayer Card
        QazaPrayerCard(
          prayerIcon: Icon(LucideIcons.sunset, color: AppColors.maghribColor, size: 20,),
          prayerName: "Maghrib",
          remainingQazaPrayers: safeToInt(controller.remainingMaghribPrayers.value),
          totalQazaPrayers: safeToInt(controller.totalMaghribPrayers),
          progressColor: AppColors.maghribColor,
        ),

        SizedBox(height: 12,),


        /// Isha Prayer Card
        QazaPrayerCard(
          prayerIcon: Icon(LucideIcons.moon, color: AppColors.ishaColor, size: 20,),
          prayerName: "Isha",
          remainingQazaPrayers: safeToInt(controller.remainingIshaPrayers.value),
          totalQazaPrayers: safeToInt(controller.totalIshaPrayers),
          progressColor: AppColors.ishaColor,
        ),

        SizedBox(height: 12,),



      ],
    );
  }




  /// UI - Qaza Calculate Dialog
  void QazaCalculateDialog(context) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Calculate Qaza",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      color: AppColors.greyColor,
                      icon: Icon(Icons.close),
                    )
                  ],
                ),

                const SizedBox(height: 12),

                Text(
                  "CURRENT AGE *",
                  style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: AppColors.grey500
                  ),
                ),
                const SizedBox(height: 5),
                TextFormField(
                  controller: controller.ageController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Enter your age",
                    filled: true,
                    fillColor: AppColors.grey50,
                    hintStyle: GoogleFonts.inter(
                        fontSize: 12,
                        color: AppColors.grey500
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.emerald500, width: 2),
                    ),
                    hoverColor: AppColors.grey100,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.grey200),
                    ),
                  ),
                  textInputAction: TextInputAction.next,
                ),

                const SizedBox(height: 12),


                Text(
                  "AGE OF PUBERTY *",
                  style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: AppColors.grey500
                  ),
                ),
                const SizedBox(height: 5),
                TextFormField(
                  controller: controller.pubertyAgeController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Puberty age",
                    filled: true,
                    fillColor: AppColors.grey50,
                    hintStyle: GoogleFonts.inter(
                        fontSize: 12,
                        color: AppColors.grey500
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.emerald500, width: 2),
                    ),
                    hoverColor: AppColors.grey100,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.grey200),
                    ),
                  ),
                  textInputAction: TextInputAction.next,
                ),




                const SizedBox(height: 12),


                Text(
                  "YEARS OF REGULAR PRAYER *",
                  style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: AppColors.grey500
                  ),
                ),
                const SizedBox(height: 5),
                TextFormField(
                  controller: controller.prayerController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Have been regularly praying for?",
                    filled: true,
                    fillColor: AppColors.grey50,
                    hintStyle: GoogleFonts.inter(
                        fontSize: 12,
                        color: AppColors.grey500
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.emerald500, width: 2),
                    ),
                    hoverColor: AppColors.grey100,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: AppColors.grey200),
                    ),
                  ),
                ),



                SizedBox(height: 20,),


                InkWell(
                  onTap: (){
                    if(!controller.validateQazaCalculationForm()){
                      return;
                    }


                    if(controller.qazaBox.isNotEmpty){
                      controller.qazaBox.clear();
                    }



                    controller.calculateTotalQazaNamaz();

                    controller.remainingFajrPrayers.value = controller.totalFajrPrayers;
                    controller.remainingDhuhrPrayers.value = controller.totalDhuhrPrayers;
                    controller.remainingAsrPrayers.value = controller.totalAsrPrayers;
                    controller.remainingMaghribPrayers.value = controller.totalMaghribPrayers;
                    controller.remainingIshaPrayers.value = controller.totalIshaPrayers;

                    Get.back();
                  },
                  child: Container(
                      width: MediaQuery.of(context).size.width,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.emerald500.withOpacity(0.20), // glow color
                            blurRadius: 30,   // softness
                            spreadRadius: 1,  // glow size
                            offset: const Offset(0, 20), // downward glow
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(LucideIcons.calculator, size: 20, color: AppColors.whiteColor),
                          SizedBox(width: 8,),
                          Text(
                              "Calculate Now",
                              style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.whiteColor
                              )
                          ),
                        ],
                      )
                  ),
                ),


                SizedBox(height: 10,),


                Center(
                  child: Text(
                      "Estimation based on 365 days per year.",
                      style: GoogleFonts.inter(
                          fontSize: 10,
                          color: AppColors.grey400
                      )
                  ),
                ),

                SizedBox(height: 10,),

              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false,
    );

  }




  int safeToInt(double value) {
    if (value.isNaN || value.isInfinite || value == null) {
      return 0;
    }
    return value.toInt();
  }
  
}
