import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/theme/app_colors.dart';

import '../controllers/auth_controller.dart';
import '../controllers/firebase_auth.dart';

class AuthView extends GetView<AuthController> {
  const AuthView({super.key});
  @override
  Widget build(BuildContext context) {

    final controller = Get.put(AuthController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body:Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [


            ///------- LOGO -------///
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.emerald500.withOpacity(0.1),
                      spreadRadius: 10,
                      blurRadius: 10,
                    )
                  ]
              ),
              child: ClipOval(child: Image.asset("assets/images/qaza_log_logo_bg_removed.png", )),
            ),
            ///------- LOGO -------///


            SizedBox(height: 20,),

            ///------- App Name -------///
            Text(
                "Qaza Log",
                style: GoogleFonts.inter(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: AppColors.blackColor,
                )
            ),
            ///------- App Name -------///


            Text(
              "BISMILLAH",
              style: GoogleFonts.outfit(
                fontSize: 16,
                color: AppColors.blackColor.withOpacity(0.2),
                letterSpacing: 3
              ),
            ),

            SizedBox(height: 40,),


            ///------- Main Login Content -------///
            Container(
              padding: EdgeInsets.symmetric(horizontal: 30),
              width: MediaQuery.of(context).size.width * 0.9,
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(34),
              ),
              child: Column(
                children: [

                  SizedBox(height: 25,),

                  Text(
                      "Welcome Back",
                      style: GoogleFonts.inter(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.blackColor,
                      )
                  ),

                  SizedBox(height: 5,),

                  Text(
                    "Securely track your progress on any device.",
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppColors.blackColor.withOpacity(0.3),
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 35,),


                  ///------- Login Button -------///
                  Container(
                      width: MediaQuery.of(context).size.width * 0.7,
                      height: 60,
                      decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.greyColor.withOpacity(0.3), width: 1)
                      ),
                      child: ElevatedButton(
                          onPressed: () async {
                            try {
                              final user = await controller.signInWithGoogle();
                              if (user) {
                                controller.signInSuccessful();

                                // Navigate to launcher
                                Get.offAllNamed('/launcher');
                              } else {
                                Get.snackbar("Cancelled", "Sign in was cancelled");
                              }
                            } catch (e) {
                              Get.snackbar("Error", "Sign in failed: ${e.toString()}");
                            }
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14)
                              )
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset("assets/images/google_logo.svg"),
                                SizedBox(width: 10,),
                                Text(
                                    "Continue with Google",
                                    style: GoogleFonts.outfit(
                                        fontSize: 16,
                                        color: AppColors.blackColor,
                                        fontWeight: FontWeight.bold
                                    )
                                )
                              ],
                            ),
                          )
                      )
                  ),
                  ///------- Login Button -------///

                  SizedBox(height: 35,),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lock_outline_rounded, color: AppColors.whiteColor.withOpacity(0.7), size: 12,),

                      SizedBox(width: 5,),

                      Text(
                          "CONSISTENCY IS KEY",
                          style: GoogleFonts.outfit(
                              fontSize: 10,
                              color: AppColors.blackColor.withOpacity(0.3),
                              letterSpacing: 4
                          )
                      )
                    ],
                  ),

                  SizedBox(height: 25,),

                ],
              ),
            ),
            ///------- Main Login Content -------///




            SizedBox(height: 60,),



            ///------- Terms and Conditions -------///
            RichText(
                text: TextSpan(
                    text: "By continuing, you agree to Qaza Log's\n",
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: AppColors.blackColor.withOpacity(0.3),
                    ),

                    children: [
                      TextSpan(
                          text: "Terms of Service",
                          style: GoogleFonts.inter(
                              fontSize: 12,
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline
                          )
                      ),
                      TextSpan(
                          text: " & ",
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.blackColor.withOpacity(0.3),
                          )
                      ),
                      TextSpan(
                          text: "Privacy Policy",
                          style: GoogleFonts.inter(
                              fontSize: 12,
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.underline
                          )
                      )
                    ]
                )
            ),
            ///------- Terms and Conditions -------///


          ],
        ),
      )
    );
  }
}
