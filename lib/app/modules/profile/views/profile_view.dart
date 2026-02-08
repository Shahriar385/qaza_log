import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/theme/app_colors.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});
  @override
  Widget build(BuildContext context) {

    final controller = Get.put(ProfileController());


    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [

              SizedBox(height: 40,),
          
              Container(
                height: 200,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.emerald500.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 10,
                      offset: Offset(0, 10)
                    )
                  ]
                ),
                child: Stack(
                  alignment: Alignment.topCenter,
                  clipBehavior: Clip.none,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width,
                          height: 70,
                          decoration: BoxDecoration(
                            color: AppColors.witrColor,
                            borderRadius: BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32))
                          ),
                        ),
          
          
                        SizedBox(height: 30,),
                        
                        Text(
                          "Sahariar Hossain",
                          style: GoogleFonts.inter(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: AppColors.slate900
                          )
                        ),
          
                        Text(
                            "asahariar385@gmail.com",
                            style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.slate500
                            )
                        ),
                      ],
                    ),
          
                    Positioned(
                      top: -MediaQuery.of(context).size.height*0.03,
                      child: ClipOval(child: Image.network(controller.user_box.get('user_details')['photoUrl']),)
                    ),


                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        height: 70,
                        width: 50,
                        decoration: BoxDecoration(
                          color: AppColors.blackColor.withOpacity(0.2),
                          borderRadius: BorderRadius.only(topRight: Radius.circular(32))
                        ),
                        child: IconButton(color: AppColors.whiteColor, onPressed: () {
                          controller.settingsController.signOut();
                        }, icon: Icon(Icons.exit_to_app, size: 25), tooltip: "LogOut",),
                      )
                    )
                  ],
                ),
              ),
          
              SizedBox(height: 20,),
          
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(color: AppColors.asrColor.withOpacity(0.5), width: 1)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.asrColor.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(100)
                            ),
                            child: Icon(LucideIcons.calculator, color: AppColors.asrColor, size: 20,),
                          ),
          
                          SizedBox(height: 14,),
          
                          Text(
                            "TOTAL QAZA",
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.grey400
                            )
                          ),
          
                          SizedBox(height: 1,),
                          
                          Text(
                            "2190",
                            style: GoogleFonts.inter(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.slate900
                            )
                          )
                        ],
                      ),
                    ),
                  ),
          
          
                  SizedBox(width: 10,),
          
          
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(color: AppColors.primaryColor.withOpacity(0.5), width: 1)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                color: AppColors.emerald500.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(100)
                            ),
                            child: Icon(LucideIcons.medal, color: AppColors.primaryColor, size: 20,),
                          ),
          
                          SizedBox(height: 14,),
          
                          Text(
                              "COMPLETED",
                              style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.grey400
                              )
                          ),
          
                          SizedBox(height: 1,),
          
                          Text(
                              "120",
                              style: GoogleFonts.inter(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryColor
                              )
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
          
              SizedBox(height: 20,),
          
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(color: AppColors.maghribColor.withOpacity(0.5), width: 1)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                color: AppColors.maghribColor.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(100)
                            ),
                            child: Icon(LucideIcons.history, color: AppColors.maghribColor, size: 20,),
                          ),
          
                          SizedBox(height: 14,),
          
                          Text(
                              "REMAINING" ,
                              style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.grey400
                              )
                          ),
          
                          SizedBox(height: 1,),
          
                          Text(
                              "2190",
                              style: GoogleFonts.inter(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.maghribColor
                              )
                          )
                        ],
                      ),
                    ),
                  ),
          
          
                  SizedBox(width: 10,),
          
          
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(color: AppColors.ishaColor.withOpacity(0.5), width: 1)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                color: AppColors.ishaColor.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(100)
                            ),
                            child: Icon(Icons.local_fire_department, color: AppColors.ishaColor, size: 20,),
                          ),
          
                          SizedBox(height: 14,),
          
                          Text(
                              "DAILY STREAK",
                              style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.grey400
                              )
                          ),
          
                          SizedBox(height: 1,),
          
                          Text(
                              "120",
                              style: GoogleFonts.inter(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.ishaColor
                              )
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),


              SizedBox(height: 20,),


              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.slate900,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Spiritual Growth",
                            style: GoogleFonts.inter(
                              fontSize:
                              18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.whiteColor
                            )
                          ),

                          SizedBox(height: 3,),


                          Padding(
                            padding: const EdgeInsets.only(right: 100),
                            child: Text(
                              "Consistency is the key to success.",
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.whiteColor.withOpacity(0.7)
                              )
                            ),
                          ),


                          SizedBox(height: 20,),

                          Row(
                            children: [
                              Text(
                                "LEVEL",
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.whiteColor.withOpacity(0.7)
                                )
                              ),

                              Spacer(),

                              Text(
                                "3%",
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.emerald500
                                )
                              )
                            ],
                          ),

                          SizedBox(height: 12,),

                          LinearProgressIndicator(
                            value: 0.3,
                            backgroundColor: AppColors.whiteColor.withOpacity(0.2),
                            color: AppColors.emerald500,
                            borderRadius: BorderRadius.circular(100),
                            minHeight: 15,
                          ),


                          SizedBox(height: 20,),

                          Center(
                            child: Text(
                              "2135 more prayers to unlock 'Diligent Servant' badge",
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: AppColors.whiteColor.withOpacity(0.7),
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          )

                        ],
                      ),
                    ),


                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.emerald500.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: AppColors.emerald500.withOpacity(0.5), width: 1)
                        ),
                      child: Text(
                        "RANK: SERVANT",
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: AppColors.emerald500
                        )
                      ),
                    )),
                    
                    
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Transform.rotate(
                          angle: 0.4,
                          child: Icon(LucideIcons.trophy, color: AppColors.whiteColor.withOpacity(0.1), size: 120,))
                    )
                  ],
                ),
              ),

              SizedBox(height: 20,),

          
            ],
          ),
        ),
      )
    );
  }
}
