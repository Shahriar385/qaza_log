import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qaza_log/app/theme/app_colors.dart';

class PrivacyDialogContent extends StatelessWidget {
  const PrivacyDialogContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(52),
        color: Colors.white,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.fromLTRB(40, 34, 40, 20),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(52),
                    topRight: Radius.circular(52),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Row(
                            children: [
                              Text(
                                "Privacy Policy",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),

                              SizedBox(width: 12,),

                              Icon(LucideIcons.shieldEllipsis)
                            ],
                          ),
                          SizedBox(height: 6),
                          Text(
                            "How we protect your spiritual journey data.",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white70,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),

              // Content
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(40, 25, 40, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "1. Data Collection",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Qaza Log collects basic identity information through Google Authentication, including your Name, Email Address, and Profile Picture.",
                        style: TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        "2. Local Storage",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                          children: [
                            TextSpan(
                                text:
                                "Your prayer counts, logs, and targets are "),
                            TextSpan(
                              text: "stored exclusively on your device",
                              style: TextStyle(
                                color: Color(0xFF0F9D76),
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            TextSpan(
                                text:
                                " using local storage technology. We do not sync your prayer logs to a central server unless you explicitly use a backup service (not currently implemented)."),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        "3. Spiritual Intelligence",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                          children: [
                            TextSpan(
                                text:
                                "We use the Google Gemini API to generate spiritual motivation. While we pass your remaining prayer count to customize the motivation, "),
                            TextSpan(
                              text: "no personally identifiable information",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                                text:
                                " (like name or email) is shared with the API."),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),






                      // Section 4
                      const Text(
                        "4. Third-Party Services",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Our application integrates with:",
                        style: TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                      const SizedBox(height: 8),

                      _buildBullet(
                        title: "Google Auth",
                        description: "For secure account access.",
                      ),

                      _buildBullet(
                        title: "Google Gemini API",
                        description: "For personalized Hadith generation.",
                      ),

                      _buildBullet(
                        title: "DiceBear",
                        description: "For profile avatar generation.",
                      ),

                      const SizedBox(height: 20),

// Section 5
                      const Text(
                        "5. Data Deletion",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'You have full control over your data. You can clear your logs at any time using the "Reset Tracker" button in Settings, or by clearing your browser cache.',
                        style: TextStyle(fontSize: 14, color: Colors.black87),
                      ),

                      const SizedBox(height: 20),

// Divider
                      Container(
                        height: 1,
                        color: Colors.grey.shade300,
                      ),

                      const SizedBox(height: 12),

// Footer
                      const Center(
                        child: Text(
                          "LAST UPDATED: FEB 2026 • VERSION 1.0.0",
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 1,
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      const SizedBox(height: 10),


                    ],
                  ),
                ),
              ),

              // Button
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                child:   InkWell(
                  onTap: (){
                    Get.back();
                  },
                  child: Container(
                      width: MediaQuery.of(context).size.width,
                      height: 50,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.emerald500.withOpacity(0.20), // glow color
                            blurRadius: 30,   // softness
                            spreadRadius: 1,  // glow size
                            offset: const Offset(0, 20), // downward glow
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                            "I Understand",
                            style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.whiteColor
                            )
                        ),
                      )
                  ),
                ),
              ),
            ],
          ),

          Positioned(top:0, right: -20,
              child: Transform.rotate(angle: 0.2,
              child: Icon(Icons.remove_red_eye_outlined, size: 180, color: AppColors.grey100.withOpacity(0.1),))
          ),

          Positioned(
            top: -10,
            right: 0,
            child: InkWell(
              onTap: () => Get.back(),
              child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: AppColors.grey100.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(100)
                  ),
                  child: const Icon(
                      Icons.close,
                      color: Colors.white)
              ),
            ),
          )

        ],

      )
    );
  }
  Widget _buildBullet({
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "•  ",
            style: TextStyle(fontSize: 14, height: 1.5),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 14, color: Colors.black87),
                children: [
                  TextSpan(
                    text: "$title: ",
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }



}
