import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../theme/app_colors.dart';

class CustomBottomNav extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;
  final margin;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.margin,
  });

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  @override
  Widget build(BuildContext context) {


    return Container(
      height: 90,
      margin: EdgeInsets.symmetric(horizontal: widget.margin),
      decoration: BoxDecoration(
        color: Theme.of(context).bottomNavigationBarTheme.backgroundColor ??
            (Get.isDarkMode ? AppColors.darkOnBackgroundColor : AppColors.whiteColor),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Get.isDarkMode? AppColors.greyColor.withOpacity(0.1) : AppColors.blackColor.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            index: 0,
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
            label: 'Home',
          ),
          _buildNavItem(
            index: 1,
            image: Image.asset("assets/images/salah_full.png", width: 24, height: 24, color: AppColors.grey400,),
            activeImage: Image.asset("assets/images/salah_full.png", width: 25, height: 25, color: AppColors.primaryColor,),
            label: 'Daily',
          ),
          _buildNavItem(
            index: 2,
            icon: LucideIcons.calculator,
            activeIcon: LucideIcons.calculator600,
            label: 'Qaza',
          ),
          _buildNavItem(
            index: 3,
            icon: Icons.person_4_outlined,
            activeIcon: Icons.person_4,
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    IconData? icon,
    IconData? activeIcon,
    required String label,
    Image? image,
    Image? activeImage,
  }) {
    final isActive = widget.currentIndex == index;

    return GestureDetector(
      onTap: () => widget.onTap(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: isActive ? BoxDecoration(
          color: AppColors.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ) : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            image != null
                ? isActive? activeImage! : image
                : Icon(
              isActive ? activeIcon : icon,
              color: isActive ? AppColors.primaryColor :
              Get.isDarkMode ? AppColors.grey400 : AppColors.greyColor,
              size: 24,
            ),

            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                color: isActive ? AppColors.primaryColor :
                Get.isDarkMode ? AppColors.grey400 : AppColors.greyColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}