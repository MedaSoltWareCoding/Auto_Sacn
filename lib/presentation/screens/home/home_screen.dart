import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routes/app_routes.dart';
import '../../controllers/home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Get.toNamed(AppRoutes.profile),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Obx(() => Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Icon(
                      controller.isConnected.value ? Icons.bluetooth_connected : Icons.bluetooth_disabled,
                      size: 64,
                      color: controller.isConnected.value ? Colors.greenAccent : Colors.redAccent,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      controller.isConnected.value ? 'متصل بجهاز OBD2' : 'غير متصل',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: controller.toggleConnection,
                      child: Text(controller.isConnected.value ? 'قطع الاتصال' : AppStrings.connectObd),
                    ),
                  ],
                ),
              ),
            )),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(child: _buildDataCard(context, AppStrings.rpm, controller.rpm, Icons.speed)),
                const SizedBox(width: 16),
                Expanded(child: _buildDataCard(context, AppStrings.speed, controller.speed, Icons.directions_car)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildDataCard(context, AppStrings.temp, controller.temp, Icons.thermostat)),
                const SizedBox(width: 16),
                Expanded(child: _buildDataCard(context, AppStrings.fuel, controller.fuel, Icons.local_gas_station)),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.build),
              label: const Text(AppStrings.scanFaults),
              onPressed: () => Get.toNamed(AppRoutes.diagnostics),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.smart_toy),
              label: const Text(AppStrings.aiAssistant),
              onPressed: () => Get.toNamed(AppRoutes.aiChat),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataCard(BuildContext context, String title, Rx<dynamic> value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Theme.of(context).primaryColor),
            const SizedBox(height: 8),
            Text(title, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 8),
            Obx(() => Text(
              value.value.toString(),
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            )),
          ],
        ),
      ),
    );
  }
}

