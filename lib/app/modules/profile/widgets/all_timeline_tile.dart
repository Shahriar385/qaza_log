import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:qaza_log/app/modules/qaza/controllers/qaza_controller.dart';
import 'badge_timeline_tile.dart';

Column AllTimelineTime(){

  QazaController qazaController = Get.put(QazaController());

  double remainingPrayers = qazaController.remainingFajrPrayers.value + qazaController.remainingDhuhrPrayers.value + qazaController.remainingAsrPrayers.value + qazaController.remainingMaghribPrayers.value + qazaController.remainingIshaPrayers.value;
  double totalPrayers = qazaController.totalFajrPrayers + qazaController.totalDhuhrPrayers + qazaController.totalAsrPrayers + qazaController.totalMaghribPrayers + qazaController.totalIshaPrayers;

  double percent = ((totalPrayers - remainingPrayers) / totalPrayers) * 100;

  return Column(
    children: [
      BadgeTimelineTile(
        isFirst: true,
        isLast: false,
        isPast: true,
        icon: Icons.done,
        badgeText: "Seeker",
        badgeDescription: "The humble beginning of a sacred journey to reclaim missed prayers.",
        requiredInPercent: 0,
      ),

      BadgeTimelineTile(
        isFirst: false,
        isLast: false,
        isPast: percent >= 10? true: false,
        icon: Icons.done,
        badgeText: "Beginner",
        badgeDescription: "Foundations are being laid. The first steps of many.",
        requiredInPercent: 10,
      ),

      BadgeTimelineTile(
        isFirst: false,
        isLast: false,
        isPast: percent >= 20? true: false,
        icon: Icons.done,
        badgeText: "Consistent",
        badgeDescription: "Worship has become a regular heartbeat in your daily life.",
        requiredInPercent: 20,
      ),

      BadgeTimelineTile(
        isFirst: false,
        isLast: false,
        isPast: percent >= 30? true: false,
        icon: Icons.done,
        badgeText: "Devoted",
        badgeDescription: "A deep sense of peace accompanies every completed prayer.",
        requiredInPercent: 30,
      ),

      BadgeTimelineTile(
        isFirst: false,
        isLast: false,
        isPast: percent >= 40? true: false,
        icon: Icons.done,
        badgeText: "Committed",
        badgeDescription: "Prioritizing the afterlife through discipline and focus.",
        requiredInPercent: 40,
      ),

      BadgeTimelineTile(
        isFirst: false,
        isLast: false,
        isPast: percent >= 50? true: false,
        icon: Icons.done,
        badgeText: "Disciplined",
        badgeDescription: "Halfway point! Your resolve is as firm as a pillar of stone.",
        requiredInPercent: 50,
      ),

      BadgeTimelineTile(
        isFirst: false,
        isLast: false,
        isPast: percent >= 60? true: false,
        icon: Icons.done,
        badgeText: "Prayer Reviver",
        badgeDescription: "Breathing spiritual life back into your book of deeds.",
        requiredInPercent: 60,
      ),

      BadgeTimelineTile(
        isFirst: false,
        isLast: false,
        isPast: percent >= 75? true: false,
        icon: Icons.done,
        badgeText: "Sajdah Champion",
        badgeDescription: "The ground bears witness to your numerous prostrations.",
        requiredInPercent: 75,
      ),

      BadgeTimelineTile(
        isFirst: false,
        isLast: false,
        isPast: percent >= 90? true: false,
        icon: Icons.done,
        badgeText: "Guardian of Salah",
        badgeDescription: "A true protector of the prayer. The finish line is in sight.",
        requiredInPercent: 90,
      ),

      BadgeTimelineTile(
        isFirst: false,
        isLast: true,
        isPast: percent >= 100? true: false,
        icon: Icons.done,
        badgeText: "Al-Kamil",
        badgeDescription: "Completion. A pure and perfect fulfillment of your duty.",
        requiredInPercent: 100,
      ),


      SizedBox(height: MediaQuery.of(Get.context!).size.height*0.2,),

    ],
  );
}