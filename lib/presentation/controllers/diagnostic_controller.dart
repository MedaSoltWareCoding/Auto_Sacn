import 'package:get/get.dart';
import '../../domain/entities/dtc_code.dart';

class DiagnosticController extends GetxController {
  var isScanning = false.obs;
  var faults = <DtcCode>[].obs;

  void scanFaults() async {
    isScanning.value = true;
    faults.clear();
    // Simulate deep OBD scan delay (sci-fi feel)
    await Future.delayed(const Duration(seconds: 3));
    faults.assignAll([
      DtcCode(
        code: 'P0300',
        description: 'Diagnostics (with 10 detailed system folders)',
        possibleCauses: ['قصور عشوائي في أسطوانات المحرك'],
        suggestedSolutions: ['الفحص العميق للمحرك'],
      ),
      DtcCode(
        code: 'C1201',
        description: 'Maintenance (with a dynamic trend prediction chart)',
        possibleCauses: ['عطل في حساس السرعة المستقلة'],
        suggestedSolutions: ['إعادة برمجة الحساس السحابية'],
      ),
      DtcCode(
        code: 'P0075008',
        description: 'ضعف تدفق النظام الأساسي والبطارية',
        possibleCauses: ['استهلاك عالي للبطارية غير مبرر'],
        suggestedSolutions: ['تحليل استهلاك الطاقة المتقدم'],
      )
    ]);
    isScanning.value = false;
  }
}

