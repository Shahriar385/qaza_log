import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_colors.dart';
import '../controllers/daily_controller.dart';

class DailyPrayerCards extends StatefulWidget {

  Icon prayerIcon;
  String prayerName;

  DailyPrayerCards({
    super.key,
    required this.prayerIcon,
    required this.prayerName,
  });

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return DailyPrayerCardsState();
  }
}

class DailyPrayerCardsState extends State<DailyPrayerCards>{
  late var controller = DailyController();

  @override
  void initState() {
    super.initState();
    controller = DailyController();
    controller.onInit();
  }

  @override
  Widget build(BuildContext context) {

    // TODO: implement build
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
                    elevation: 20,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(42),
                    ),
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(42),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16, right: 16, top: 18,bottom: 16),
                        child: Column(
                          children: [
                            Container(
                                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 18),
                                decoration: BoxDecoration(
                                    color: AppColors.fajrColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: AppColors.fajrColor.withOpacity(0.1), width: 1)
                                ),
                                child: widget.prayerIcon,
                            ),

                            SizedBox(height: 15,),

                            Text(
                                widget.prayerName,
                                style: GoogleFonts.inter(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.blackColor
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