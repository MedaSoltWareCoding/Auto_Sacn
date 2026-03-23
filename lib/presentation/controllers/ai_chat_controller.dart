import 'package:get/get.dart';
import '../../domain/entities/chat_message.dart';
import '../../data/datasources/ai_data_source.dart';
import '../../data/repositories/ai_repository_impl.dart';

class AiChatController extends GetxController {
  var messages = <ChatMessage>[].obs;
  var isTyping = false.obs;
  final AiRepositoryImpl _repository = AiRepositoryImpl(dataSource: AiDataSource());

  @override
  void onInit() {
    super.onInit();
    messages.add(ChatMessage(
      id: DateTime.now().toString(),
      text: 'مرحباً بك في المساعد الذكي AutoScan AI. كيف يمكنني مساعدتك في صيانة سيارتك اليوم؟',
      isUser: false,
      timestamp: DateTime.now(),
    ));
  }

  void sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    
    messages.add(ChatMessage(
      id: DateTime.now().toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    ));

    isTyping.value = true;

    try {
      String response = await _repository.getDiagnosticAdvice(text);
      messages.add(ChatMessage(
        id: DateTime.now().toString(),
        text: response,
        isUser: false,
        timestamp: DateTime.now(),
      ));
    } catch (e) {
      messages.add(ChatMessage(
        id: DateTime.now().toString(),
        text: 'عذراً، حدث خطأ أثناء الاتصال بالذكاء الاصطناعي.',
        isUser: false,
        timestamp: DateTime.now(),
      ));
    } finally {
      isTyping.value = false;
    }
  }
}
