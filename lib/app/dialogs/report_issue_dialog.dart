import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qaza_log/app/theme/app_colors.dart';

class ReportIssueDialog extends StatefulWidget {
  const ReportIssueDialog({super.key});
  @override
  State<ReportIssueDialog> createState() => _ReportIssueDialogState();
}

class _ReportIssueDialogState extends State<ReportIssueDialog> {
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void dispose() {
    subjectController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Colors matched roughly to the screenshot
    Color headerColor = AppColors.maghribColor; // coral red tone
    Color lightGrey = AppColors.grey100;
    Color hintGrey = AppColors.grey400;

    final double dialogWidth = MediaQuery.of(context).size.width * 0.9;
    final double dialogHeight = MediaQuery.of(context).size.height * 0.70;



    return Center(
      child: Material(
        color: Colors.transparent,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: dialogWidth,
              height: dialogHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(52),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.18),
                    blurRadius: 28,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Header (curved, with icons)
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(52),
                      topRight: Radius.circular(52),
                    ),
                    child: Container(
                      height: dialogHeight * 0.22,
                      width: double.infinity,
                      padding: const EdgeInsets.only(left: 40, right: 40, top: 30),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [headerColor, const Color(0xFFFF6F7F)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Stack(
                        children: [
                          // Title
                          Align(
                            alignment: Alignment.topLeft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 6),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Report Issue',
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 26,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Icon(
                                      Icons.info_outline,
                                      size: 25,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Encountered a bug? Tell us about it.',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white.withOpacity(0.92),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),


                        ],
                      ),
                    ),
                  ),

                  // Body
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 30, right: 30, top: 30),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            // Problem subject label + field
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'PROBLEM SUBJECT',
                                style: GoogleFonts.poppins(
                                  color: const Color(0xFF9CAEB9),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: lightGrey,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              child: TextField(
                                controller: subjectController,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'e.g. Prayer count not updating',
                                  hintStyle: GoogleFonts.poppins(fontSize: 13, color: hintGrey),
                                ),
                                style: GoogleFonts.poppins(fontSize: 14),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Description label + text area
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'DESCRIPTION',
                                style: GoogleFonts.poppins(
                                  color: const Color(0xFF9CAEB9),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: lightGrey,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              child: TextField(
                                controller: descriptionController,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Please describe what happened...',
                                  hintStyle: GoogleFonts.poppins(fontSize: 13, color: hintGrey),
                                ),
                                maxLines: 6,
                                style: GoogleFonts.poppins(fontSize: 14),
                              ),
                            ),
                            const SizedBox(height: 22),

                            // Submit button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  backgroundColor: headerColor,
                                  elevation: 6,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  shadowColor: headerColor.withOpacity(0.35),
                                ),
                                onPressed: () {
                                  // Implement actual submission logic here
                                  final subject = subjectController.text.trim();
                                  final description = descriptionController.text.trim();
                                  // For demo, just show a snackbar
                                  Navigator.of(context).pop();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        subject.isEmpty && description.isEmpty
                                            ? 'Report submitted (demo).'
                                            : 'Report submitted: "$subject".',
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.send_outlined, color: Colors.white,),
                                label: Text(
                                  'Submit Report',
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            // Footer small text
                            Text(
                              'Your account and device info will be included to help us debug.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF9CAEB9),
                                fontSize: 12,
                              ),
                            ),

                            const SizedBox(height: 12),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Subtle decorative rounded phone shape (faint) - optional
            Positioned(
              right: -20,
              top: 0,
              child: Opacity(
                opacity: 0.06,
                child: Transform.rotate(
                  angle: 0.2,
                  child: Icon(Icons.smartphone, size: dialogHeight * 0.3, color: Colors.white),
                ),
              ),
            ),


            Positioned(
              top: -10,
              right: 0,
              child: InkWell(
                onTap: () => Get.back(),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(Icons.close, size: 25, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        )
      ),
    );
  }
}