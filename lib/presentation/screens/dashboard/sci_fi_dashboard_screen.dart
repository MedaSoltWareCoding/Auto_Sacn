import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/sci_fi_theme.dart';
import '../../../core/routes/app_routes.dart';
import '../../controllers/diagnostic_controller.dart';
import '../../controllers/home_controller.dart';

class SciFiDashboardScreen extends StatelessWidget {
  const SciFiDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());
    Get.put(DiagnosticController());

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 900;

        return Scaffold(
          backgroundColor: SciFiTheme.backgroundDark,
          drawer: isMobile ? _buildMobileDrawer(context) : null,
          body: SafeArea(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 1.5,
                  colors: [SciFiTheme.backgroundLight, SciFiTheme.backgroundDark],
                ),
              ),
              child: Column(
                children: [
                  _buildTopBar(context, isMobile),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isMobile) _buildSidebar(),
                        if (!isMobile) _buildFaultsPanel(width: 300),
                        Expanded(child: _buildMainContent(isMobile: isMobile, maxWidth: constraints.maxWidth)),
                      ],
                    ),
                  ),
                  if (!isMobile) _buildBottomBar(),
                ],
              ),
            ),
          ),
          bottomNavigationBar: isMobile ? _buildMobileBottomBar() : null,
        );
      },
    );
  }

  Widget _buildTopBar(BuildContext context, bool isMobile) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (isMobile)
                Builder(
                  builder: (ctx) => IconButton(
                    icon: const Icon(Icons.menu, color: SciFiTheme.cyanPrimary, size: 28),
                    onPressed: () => Scaffold.of(ctx).openDrawer(),
                  ),
                )
              else
                const Icon(Icons.menu, color: SciFiTheme.cyanPrimary, size: 28),
              SizedBox(width: isMobile ? 8 : 16),
              Text(
                'AUTO-SCAN AI',
                style: TextStyle(
                  color: SciFiTheme.cyanPrimary,
                  fontSize: isMobile ? 18 : 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: isMobile ? 1 : 2,
                ),
              ),
            ],
          ),
          Row(
            children: [
              if (!isMobile) ...[
                Icon(Icons.wifi, color: SciFiTheme.cyanPrimary.withAlpha(128)),
                const SizedBox(width: 16),
                Icon(Icons.signal_cellular_alt, color: SciFiTheme.cyanPrimary.withAlpha(128)),
                const SizedBox(width: 16),
                Icon(Icons.volume_up, color: SciFiTheme.cyanPrimary.withAlpha(128)),
                const SizedBox(width: 16),
              ],
              GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.profile),
                child: Icon(Icons.settings, color: SciFiTheme.cyanPrimary.withAlpha(isMobile ? 255 : 128)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: SciFiTheme.backgroundDark,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            decoration: const BoxDecoration(
              color: SciFiTheme.panelBackground,
              border: Border(bottom: BorderSide(color: SciFiTheme.cyanDim, width: 1)),
            ),
            child: const SafeArea(
              child: Text(
                'Diagnostic Menu',
                style: TextStyle(color: SciFiTheme.cyanPrimary, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(child: _buildFaultsPanel(width: double.infinity, isDrawer: true)),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 70,
      margin: const EdgeInsets.only(left: 16, bottom: 16),
      decoration: const BoxDecoration(
        color: SciFiTheme.panelBackground,
        border: Border(right: BorderSide(color: SciFiTheme.cyanDim, width: 1)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),
          GestureDetector(onTap: () => Get.toNamed(AppRoutes.aiChat), child: _sidebarIcon(Icons.psychology, 'AI', true)),
          const SizedBox(height: 30),
          _sidebarIcon(Icons.engineering, 'المحرك', false),
          const SizedBox(height: 30),
          _sidebarIcon(Icons.cloud_sync, 'السحابة', false),
        ],
      ),
    );
  }

  Widget _sidebarIcon(IconData icon, String label, bool isActive) {
    return Column(
      children: [
        Icon(icon, color: isActive ? SciFiTheme.cyanPrimary : SciFiTheme.textGrey, size: 30),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isActive ? SciFiTheme.cyanPrimary : SciFiTheme.textGrey,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildFaultsPanel({required double width, bool isDrawer = false}) {
    final DiagnosticController diagnosticController = Get.find<DiagnosticController>();
    return Container(
      width: width,
      margin: isDrawer ? EdgeInsets.zero : const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDrawer ? Colors.transparent : SciFiTheme.panelBackground,
        border: isDrawer ? null : const Border(right: BorderSide(color: SciFiTheme.cyanDim, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'سجل الأعطال والتنبؤات:',
            style: TextStyle(color: SciFiTheme.cyanPrimary, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Obx(() {
              if (diagnosticController.isScanning.value) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(color: SciFiTheme.cyanPrimary),
                      SizedBox(height: 16),
                      Text('جاري الفحص العميق...', style: TextStyle(color: SciFiTheme.cyanPrimary)),
                    ],
                  ),
                );
              }

              if (diagnosticController.faults.isEmpty) {
                return Center(
                  child: Text(
                    isDrawer ? 'لا توجد أعطال. ابدأ الفحص!' : 'النظام يعمل بكفاءة. انقر على Full Scan لبدء التشخيص.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: SciFiTheme.greenSafe),
                  ),
                );
              }

              return ListView.builder(
                itemCount: diagnosticController.faults.length,
                itemBuilder: (context, index) {
                  final fault = diagnosticController.faults[index];
                  Color indicatorColor = SciFiTheme.amberWarning;
                  if (fault.code.startsWith('P')) indicatorColor = SciFiTheme.redDanger;
                  return _faultItem(fault.code, fault.description, indicatorColor);
                },
              );
            }),
          )
        ],
      ),
    );
  }

  Widget _faultItem(String code, String desc, Color indicatorColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.black26,
        border: Border(left: BorderSide(color: indicatorColor, width: 4)),
      ),
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 70,
            child: Text(
              code,
              style: TextStyle(color: indicatorColor, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              desc,
              style: const TextStyle(color: SciFiTheme.textWhite, fontSize: 12),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMainContent({required bool isMobile, required double maxWidth}) {
    final List<Map<String, dynamic>> menuItems = [
      {'title': 'Intelligent Diagnose', 'icon': Icons.cloud_circle, 'color': Colors.blueAccent},
      {'title': 'Test Auto', 'icon': Icons.verified_user, 'color': Colors.orangeAccent}, // New Icon
      {'title': 'Local Diagnose', 'icon': Icons.car_repair, 'color': Colors.redAccent},
      {'title': 'Service Function', 'icon': Icons.build_circle, 'color': Colors.blueAccent},
      {'title': 'Remote Diagnose', 'icon': Icons.headset_mic, 'color': Colors.blueGrey},
      {'title': 'TPMS', 'icon': Icons.tire_repair, 'color': Colors.indigoAccent},
      {'title': 'Software Update', 'icon': Icons.system_update_alt, 'color': Colors.greenAccent},
      {'title': 'Diagnostic History', 'icon': Icons.manage_history, 'color': Colors.lightBlue},
      {'title': 'Feedback', 'icon': Icons.feedback, 'color': Colors.lightGreen},
      {'title': 'ADAS', 'icon': Icons.radar, 'color': Colors.indigo},
      {'title': 'Mall', 'icon': Icons.shopping_cart, 'color': Colors.red},
      {'title': 'Vehicle Coverage', 'icon': Icons.directions_car, 'color': Colors.redAccent},
      {'title': 'Info Center', 'icon': Icons.book, 'color': Colors.brown},
      {'title': 'User Info', 'icon': Icons.person_pin, 'color': Colors.lime},
      {'title': 'Other Modules', 'icon': Icons.widgets, 'color': Colors.blue},
    ];

    int crossAxisCount = 4;
    if (maxWidth < 600) {
      crossAxisCount = 2;
    } else if (maxWidth < 1100) {
      crossAxisCount = 3;
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: isMobile ? 1.0 : 1.2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return Container(
            decoration: BoxDecoration(
              color: SciFiTheme.panelBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: SciFiTheme.cyanDim.withAlpha(76)),
              boxShadow: [
                BoxShadow(
                  color: SciFiTheme.cyanDim.withAlpha(20),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                hoverColor: SciFiTheme.cyanPrimary.withAlpha(30),
                onTap: () {
                  if (item['title'] == 'Intelligent Diagnose') {
                    Get.find<DiagnosticController>().scanFaults();
                  } else if (item['title'] == 'Remote Diagnose') {
                     Get.toNamed(AppRoutes.aiChat);
                  } else if (item['title'] == 'Test Auto') {
                     Get.toNamed(AppRoutes.actuationTest);
                  }
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item['icon'], size: isMobile ? 36 : 50, color: item['color']),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Text(
                        item['title'],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: SciFiTheme.textWhite,
                          fontSize: isMobile ? 12 : 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomBar() {
    final DiagnosticController diagnosticController = Get.find<DiagnosticController>();
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: SciFiTheme.panelBackground,
        border: Border(top: BorderSide(color: SciFiTheme.cyanDim, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.home, color: SciFiTheme.cyanPrimary)),
              const SizedBox(width: 8),
              IconButton(onPressed: () {}, icon: const Icon(Icons.build, color: SciFiTheme.textGrey)),
              const SizedBox(width: 8),
              IconButton(onPressed: () {}, icon: const Icon(Icons.history, color: SciFiTheme.textGrey)),
              const SizedBox(width: 8),
              IconButton(onPressed: () => Get.toNamed(AppRoutes.aiChat), icon: const Icon(Icons.chat_bubble, color: SciFiTheme.textGrey)),
            ],
          ),
          Row(
            children: [
              _sciFiButton('Full Scan', isActive: true, onPressed: diagnosticController.scanFaults),
              const SizedBox(width: 16),
              _sciFiButton('Report History', onPressed: () {}),
              const SizedBox(width: 16),
              _sciFiButton('Cloud Connect', icon: Icons.cloud, onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileBottomBar() {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: SciFiTheme.panelBackground,
        border: Border(top: BorderSide(color: SciFiTheme.cyanDim, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.home, color: SciFiTheme.cyanPrimary)),
          IconButton(onPressed: () {
            Get.find<DiagnosticController>().scanFaults();
          }, icon: const Icon(Icons.document_scanner, color: SciFiTheme.textGrey)),
          IconButton(onPressed: () => Get.toNamed(AppRoutes.aiChat), icon: const Icon(Icons.psychology, color: SciFiTheme.textGrey)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.cloud, color: SciFiTheme.textGrey)),
        ],
      ),
    );
  }

  Widget _sciFiButton(String label, {bool isActive = false, IconData? icon, VoidCallback? onPressed}) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? SciFiTheme.cyanDim.withAlpha(128) : Colors.transparent,
          border: Border.all(color: SciFiTheme.cyanPrimary),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: SciFiTheme.cyanPrimary, size: 16),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: const TextStyle(color: SciFiTheme.textWhite, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}


class SciFiChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintLine = Paint()
      ..color = SciFiTheme.cyanPrimary
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(0, size.height * 0.8);
    path.lineTo(size.width * 0.2, size.height * 0.6);
    path.lineTo(size.width * 0.4, size.height * 0.7);
    path.lineTo(size.width * 0.6, size.height * 0.3);
    path.lineTo(size.width * 0.8, size.height * 0.4);
    path.lineTo(size.width, size.height * 0.1);

    canvas.drawPath(path, paintLine);

    // Grid lines
    final gridPaint = Paint()
      ..color = SciFiTheme.cyanDim.withAlpha(76)
      ..strokeWidth = 1;
    for (int i = 0; i < 4; i++) {
      double y = size.height * (i / 3);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

