import 'package:get/get.dart';
import 'app_routes.dart';
import '../../presentation/screens/dashboard/sci_fi_dashboard_screen.dart';
import '../../presentation/screens/diagnostics/diagnostics_screen.dart';
import '../../presentation/screens/ai_chat/ai_chat_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/actuation/actuation_test_screen.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => const SciFiDashboardScreen(),
    ),
    GetPage(
      name: AppRoutes.diagnostics,
      page: () => const DiagnosticsScreen(),
    ),
    GetPage(
      name: AppRoutes.aiChat,
      page: () => const AiChatScreen(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileScreen(),
    ),
    GetPage(
      name: AppRoutes.actuationTest,
      page: () => const ActuationTestScreen(),
    ),
  ];
}
