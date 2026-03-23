import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../controllers/diagnostic_controller.dart';

class DiagnosticsScreen extends StatelessWidget {
  const DiagnosticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DiagnosticController controller = Get.put(DiagnosticController());

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.diagnostics)),
      body: Obx(() {
        if (controller.isScanning.value) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('جاري فحص السيارة...'),
              ],
            ),
          );
        }

        if (controller.faults.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, size: 80, color: Colors.greenAccent),
                const SizedBox(height: 16),
                const Text(AppStrings.noFaults, style: TextStyle(fontSize: 20)),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: controller.scanFaults,
                  child: const Text('إعادة الفحص'),
                )
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: controller.faults.length,
          itemBuilder: (context, index) {
            final fault = controller.faults[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16.0),
              child: ExpansionTile(
                leading: const Icon(Icons.warning, color: Colors.redAccent, size: 36),
                title: Text(fault.code, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                subtitle: Text(fault.description),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('الأسباب المحتملة:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.yellow)),
                        ...fault.possibleCauses.map((c) => Text('- $c')),
                        const SizedBox(height: 12),
                        const Text('الحلول المقترحة:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.greenAccent)),
                        ...fault.suggestedSolutions.map((s) => Text('- $s')),
                      ],
                    ),
                  )
                ],
              ),
            );
          },
        );
      }),
      floatingActionButton: Obx(() => controller.isScanning.value
          ? const SizedBox()
          : FloatingActionButton(
              onPressed: controller.scanFaults,
              child: const Icon(Icons.refresh),
            )),
    );
  }
}

