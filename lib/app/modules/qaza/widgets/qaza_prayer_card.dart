import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../theme/app_colors.dart';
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

    return Container(
      padding: EdgeInsets.only(top: 20, bottom: 20, left: 12, right: 12),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(20),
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
                            color: AppColors.blackColor
                        )
                    ),

                    Text(
                        "${remainingQazaPrayers.toString()} PRAYERS LEFT",
                        style: GoogleFonts.inter(
                            fontSize: 11,
                            color: AppColors.grey400,
                            fontWeight: FontWeight.bold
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
                      color: AppColors.grey50,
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
                            color: AppColors.blackColor
                        )
                    );
                  }),

                  SizedBox(width: 5,),



                  Container(
                    padding: EdgeInsets.all(0),
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: AppColors.emerald500,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: IconButton(
                        onPressed: (){
                          controller.prayedOneQaza(prayerName);
                          HapticFeedback.lightImpact();
                          controller.saveDataIntoLocal();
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
            backgroundColor: AppColors.grey200,
            valueColor: AlwaysStoppedAnimation<Color>(progressColor ?? AppColors.primaryColor),
            minHeight: 5,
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
                        backgroundColor: AppColors.blackColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: (){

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
              top: -MediaQuery.of(context).size.height * 0.07,
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.whiteColor.withOpacity(0.3),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 1,
                      spreadRadius: 1,
                    )
                  ]
                ),
                child: Icon(LucideIcons.trophy, color: AppColors.ishaColor, size: 75),
              )
          )
        ],
      ),
    );
  }





}
