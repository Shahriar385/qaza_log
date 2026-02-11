import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:shimmer/shimmer.dart';

import '../theme/app_colors.dart';
import '../theme/theme_controller.dart';
import 'bouncyTap.dart';

class ShimmerEffect extends StatelessWidget {
  const ShimmerEffect({Key? key}) : super(key: key);

  Widget _line(BuildContext context, {double height = 12, double widthFactor = 0.6, BorderRadius? radius}) {
    final width = MediaQuery.of(context).size.width * widthFactor;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface,
        borderRadius: radius ?? BorderRadius.circular(6),
      ),
    );
  }

  Widget _circle(double size, context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: Theme.of(context).colorScheme.onSurface, shape: BoxShape.circle),
    );
  }

  @override
  Widget build(BuildContext context) {

    ThemeController themeController = Get.put(ThemeController());

    // Colors used by the shimmer. AppColors.grey200 should be a darker base.
    final baseColor = Theme.of(context).colorScheme.onSurface;
    final highlightColor = themeController.isDark.value
        ? AppColors.grey800
        : AppColors.grey200;

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10, top: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Spiritual Note Card (skeleton)
            Container(
              width: double.infinity,
              height: 170,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.emerald500.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left: title + lines
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _line(context, height: 14, widthFactor: 0.35),
                          const SizedBox(height: 12),
                          _line(context, height: 18, widthFactor: 0.9, radius: BorderRadius.circular(8)),
                          const SizedBox(height: 8),
                          _line(context, height: 18, widthFactor: 0.8, radius: BorderRadius.circular(8)),
                          const Spacer(),
                          _line(context, height: 12, widthFactor: 0.35),
                        ],
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Right: decorative placeholder (where your quotation svg was)
                    Column(
                      children: [
                        _circle(64, context),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Overall Progress Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.06), offset: const Offset(0, 4), blurRadius: 8),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _line(context, height: 16, widthFactor: 0.45),
                  const SizedBox(height: 12),
                  // progress indicators (skeleton)
                  _line(context, height: 10, widthFactor: 1.0, radius: BorderRadius.circular(6)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _line(context, height: 10, widthFactor: 0.4),
                      const Spacer(),
                      _line(context, height: 10, widthFactor: 0.2),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // pair of small placeholders to mimic stats/labels
                  Row(
                    children: [
                      Expanded(child: _line(context, height: 12, widthFactor: 0.8)),
                      const SizedBox(width: 12),
                      Expanded(child: _line(context, height: 12, widthFactor: 0.6)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// Two small cards side-by-side (Qaza Tracker, Daily Salah)
            Row(
              children: [
                Expanded(
                  child: BouncyTap(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.onSurface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.emerald500.withOpacity(0.12), width: 1),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), offset: const Offset(0, 4), blurRadius: 8)],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // icon placeholder
                          Align(alignment: Alignment.centerLeft, child: _circle(36, context)),
                          const SizedBox(height: 12),
                          _line(context, height: 14, widthFactor: 0.5),
                          const SizedBox(height: 8),
                          _line(context, height: 12, widthFactor: 0.7),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: BouncyTap(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.onSurface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.emerald500.withOpacity(0.12), width: 1),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), offset: const Offset(0, 4), blurRadius: 8)],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(alignment: Alignment.centerLeft, child: _circle(36, context)),
                          const SizedBox(height: 12),
                          _line(context, height: 14, widthFactor: 0.5),
                          const SizedBox(height: 8),
                          _line(context, height: 12, widthFactor: 0.6),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Milestone card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  _circle(40, context),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _line(context, height: 14, widthFactor: 0.6),
                        const SizedBox(height: 6),
                        _line(context, height: 12, widthFactor: 0.9),
                        const SizedBox(height: 6),
                        _line(context, height: 12, widthFactor: 0.65),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
