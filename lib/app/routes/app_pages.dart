import 'package:get/get.dart';

import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/auth_view.dart';
import '../modules/daily/bindings/daily_binding.dart';
import '../modules/daily/views/daily_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/launcher/bindings/launcher_binding.dart';
import '../modules/launcher/views/launcher_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/qaza/bindings/qaza_binding.dart';
import '../modules/qaza/views/qaza_view.dart';
import '../modules/settings/bindings/settings_binding.dart';
import '../modules/settings/views/settings_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LAUNCHER;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LAUNCHER,
      page: () => const LauncherView(),
      binding: LauncherBinding(),
    ),
    GetPage(
      name: _Paths.DAILY,
      page: () => const DailyView(),
      binding: DailyBinding(),
    ),
    GetPage(
      name: _Paths.QAZA,
      page: () => const QazaView(),
      binding: QazaBinding(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: _Paths.AUTH,
      page: () => const AuthView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
  ];
}
