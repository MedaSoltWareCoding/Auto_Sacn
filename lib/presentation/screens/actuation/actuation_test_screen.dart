import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:o3d/o3d.dart';
import '../../../core/theme/sci_fi_theme.dart';
import '../../../core/theme/theme_controller.dart';
import '../../controllers/actuation_controller.dart';

class ActuationTestScreen extends StatelessWidget {
  const ActuationTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ActuationController controller = Get.put(ActuationController());
    final ThemeController themeController = Get.find<ThemeController>();

    return Obx(() {
      final isDark = themeController.isDarkMode;
      return Scaffold(
        backgroundColor: isDark ? SciFiTheme.backgroundDark : SciFiTheme.backgroundDarkLightMode,
        appBar: AppBar(
          title: Text('ACTUATION TEST / المكونات', style: TextStyle(color: isDark ? SciFiTheme.cyanPrimary : SciFiTheme.cyanDimLight, letterSpacing: 2, fontWeight: FontWeight.bold)),
          backgroundColor: isDark ? SciFiTheme.panelBackground : SciFiTheme.panelBackgroundLightMode,
          elevation: 0,
          iconTheme: IconThemeData(color: isDark ? SciFiTheme.cyanPrimary : SciFiTheme.cyanDimLight),
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 1.5,
              colors: [
                isDark ? SciFiTheme.backgroundLight : SciFiTheme.backgroundLightLightMode, 
                isDark ? SciFiTheme.backgroundDark : SciFiTheme.backgroundDarkLightMode
              ],
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              bool isMobile = constraints.maxWidth < 900;
              return isMobile 
                ? _buildMobileLayout(controller) 
                : _buildDesktopLayout(controller);
            },
          ),
        ),
      );
    });
  }

  Widget _buildDesktopLayout(ActuationController controller) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: _buildControlGrid(controller),
        ),
        VerticalDivider(color: SciFiTheme.cyanDim.withAlpha(50), width: 1),
        Expanded(
          flex: 4,
          child: _buildCarVisualization(controller),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(ActuationController controller) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 400, // Increased from 350
            child: _buildCarVisualization(controller),
          ),
          Divider(color: SciFiTheme.cyanDim.withAlpha(50), height: 1),
          _buildControlGrid(controller),
        ],
      ),
    );
  }

  Widget _buildControlGrid(ActuationController controller) {
    final List<Map<String, dynamic>> tests = [
      {'label': 'Exterior Lighting', 'icon': Icons.lightbulb, 'onTap': controller.toggleLights, 'obs': controller.isLightsOn},
      {'label': 'Engine Mode', 'icon': Icons.engineering, 'onTap': controller.toggleEngine, 'obs': controller.isEngineRunning},
      {'label': 'HVAC Mode', 'icon': Icons.ac_unit, 'onTap': controller.toggleHvac, 'obs': controller.isHvacActive},
      {'label': 'Wipers', 'icon': Icons.waves, 'onTap': controller.toggleWipers, 'obs': controller.isWipersActive},
      {'label': 'Window Test', 'icon': Icons.window, 'onTap': controller.toggleWindows, 'obs': controller.isWindowsDown},
      {'label': 'Chassis Control', 'icon': Icons.settings_input_component, 'onTap': () {}},
      {'label': 'Vehicle Access', 'icon': Icons.lock_open, 'onTap': () {}},
      {'label': 'Power Mode', 'icon': Icons.power_settings_new, 'onTap': () {}},
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 2.0,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: tests.length,
        itemBuilder: (context, index) {
          final test = tests[index];
          final RxBool? obs = test['obs'];
          
          if (obs != null) {
            return Obx(() => _testButton(test['label'], test['icon'], test['onTap'], obs.value));
          } else {
            return _testButton(test['label'], test['icon'], test['onTap'], false);
          }
        },
      ),
    );
  }

  Widget _testButton(String label, IconData icon, VoidCallback onTap, bool isActive) {
    final isDark = Get.find<ThemeController>().isDarkMode;
    final activeColor = isDark ? SciFiTheme.cyanPrimary : SciFiTheme.cyanDimLight;
    final dimColor = isDark ? SciFiTheme.cyanDim : SciFiTheme.cyanDimLight;
    final panelBg = isDark ? SciFiTheme.panelBackground : SciFiTheme.panelBackgroundLightMode;
    final textColor = isDark ? SciFiTheme.textWhite : SciFiTheme.textBlack;
    final inactiveIconColor = isDark ? SciFiTheme.textGrey : Colors.black38;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isActive ? dimColor.withAlpha(50) : panelBg,
          border: Border.all(color: isActive ? activeColor : dimColor.withAlpha(50)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isActive ? activeColor : inactiveIconColor),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isActive ? activeColor : textColor,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarVisualization(ActuationController controller) {
    return Container(
      color: Colors.black, // Pure black to match the animated GIF
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          const Text(
            'REAL-TIME 3D DIAGNOSTICS',
            style: TextStyle(color: SciFiTheme.cyanPrimary, fontWeight: FontWeight.bold, letterSpacing: 4, fontSize: 12),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ActuationCarVisualization(controller: controller),
          ),
          const SizedBox(height: 10),
          Obx(() => Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: SciFiTheme.cyanPrimary.withAlpha(50)),
            ),
            child: Text(
              controller.carStatus,
              style: const TextStyle(color: SciFiTheme.cyanPrimary, fontWeight: FontWeight.bold, fontSize: 10),
            ),
          )),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class ActuationCarVisualization extends StatefulWidget {
  final ActuationController controller;
  const ActuationCarVisualization({super.key, required this.controller});

  @override
  State<ActuationCarVisualization> createState() => _ActuationCarVisualizationState();
}

class _ActuationCarVisualizationState extends State<ActuationCarVisualization> {
  O3DController _o3dController = O3DController();
  String? _modelDataUri;

  @override
  void initState() {
    super.initState();
    _o3dController = O3DController();
    _loadModelAsBase64();
  }

  Future<void> _loadModelAsBase64() async {
    try {
      final ByteData data = await rootBundle.load('assets/models/car.glb');
      final List<int> bytes = data.buffer.asUint8List();
      final String base64String = base64Encode(bytes);
      if (mounted) {
        setState(() {
          _modelDataUri = 'data:model/gltf-binary;base64,$base64String';
        });
      }
    } catch (e) {
      debugPrint('3D Model Load Error: $e');
      if (mounted) {
        setState(() {
          _modelDataUri = 'assets/models/car.glb';
        });
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _updateCamera() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.controller.isLightsOn.value) {
        _o3dController.cameraOrbit(0, 75, 100);
        _o3dController.cameraTarget(0, 0, 0.5);
      } else if (widget.controller.isEngineRunning.value) {
        _o3dController.cameraOrbit(45, 45, 120);
        _o3dController.cameraTarget(0, 0.5, 0);
      } else {
        _o3dController.cameraTarget(0, 0, 0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Check if platform is likely to support O3D (Web, Android, iOS)
    final bool isDesktop = Theme.of(context).platform == TargetPlatform.windows || 
                           Theme.of(context).platform == TargetPlatform.linux || 
                           Theme.of(context).platform == TargetPlatform.macOS;

    if (isDesktop) {
      return _build2DFallback();
    }

    if (_modelDataUri == null) {
      return const Center(child: CircularProgressIndicator(color: SciFiTheme.cyanPrimary));
    }

    return Obx(() {
      // Trigger camera update whenever values change
      _updateCamera();

      return Stack(
        alignment: Alignment.center,
        children: [
          O3D(
            controller: _o3dController,
            src: _modelDataUri!,
            autoRotate: !widget.controller.isLightsOn.value && !widget.controller.isEngineRunning.value,
            cameraControls: true,
            backgroundColor: Colors.transparent,
            autoPlay: true,
          ),
          
          // Component Hotspots
          if (widget.controller.isLightsOn.value)
            _buildInteractiveHotspot(Alignment.topCenter, 'HEADLIGHTS', Colors.cyanAccent),
          
          if (widget.controller.isEngineRunning.value)
             _buildInteractiveHotspot(Alignment.center, 'ENGINE UNIT', Colors.orangeAccent),

          _buildHudPointer(Alignment.topLeft, 'SENSORS', Colors.greenAccent),
          _buildHudPointer(Alignment.bottomRight, 'BATTERY', Colors.orangeAccent),
        ],
      );
    });
  }

  Widget _build2DFallback() {
    return Obx(() => Stack(
      alignment: Alignment.center,
      fit: StackFit.expand,
      children: [
        // The Animated GIF - Fully expanded to take the complete available area
        Positioned.fill(
          child: Image.asset(
            'assets/images/tt.gif',
             width: 300,
            height: 300,
          ),
        ),
        
        // Pulsing background circle overlay
        Center(
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  SciFiTheme.cyanDim.withAlpha(50),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // Optional Scanning Line Effect (Keep it for extra sci-fi feel)
        TweenAnimationBuilder(
          tween: Tween<double>(begin: -120, end: 120),
          duration: const Duration(seconds: 4),
          curve: Curves.easeInOut,
          builder: (context, value, child) {
            return Positioned(
              top: 150 + value,
              child: Container(
                width: 400,
                height: 1.5,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      SciFiTheme.cyanPrimary.withAlpha(100),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            );
          },
        ),

        // Overlay status points
        if (widget.controller.isLightsOn.value)
          _buildInteractiveHotspot(Alignment.topCenter, 'EXTERIOR LIGHTS ACTIVE', Colors.cyanAccent),
          
        if (widget.controller.isEngineRunning.value)
           _buildInteractiveHotspot(Alignment.center, 'LIVE ENGINE DATA', Colors.orangeAccent),

        _buildHudPointer(Alignment.topLeft, 'SENSORS: OK', Colors.greenAccent),
        _buildHudPointer(Alignment.bottomRight, 'BATTERY: 98%', Colors.orangeAccent),
      ],
    ));
  }

  Widget _buildInteractiveHotspot(Alignment alignment, String label, Color color) {
    return Align(
      alignment: alignment,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.gps_fixed, size: 20, color: color),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(4)),
            child: Text(label, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildHudPointer(Alignment alignment, String label, Color color) {
    return Align(
      alignment: alignment,
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: color.withAlpha(100)),
          borderRadius: BorderRadius.circular(4),
          color: Colors.black45,
        ),
        child: Text(label, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
