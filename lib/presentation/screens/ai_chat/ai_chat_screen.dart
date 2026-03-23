import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/sci_fi_theme.dart';
import '../../controllers/ai_chat_controller.dart';

class AiChatScreen extends StatelessWidget {
  const AiChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AiChatController controller = Get.put(AiChatController());
    final TextEditingController textController = TextEditingController();

    return Scaffold(
      backgroundColor: SciFiTheme.backgroundDark,
      appBar: AppBar(
        title: const Text('AUTO-SCAN AI BOT', style: TextStyle(color: SciFiTheme.cyanPrimary, fontWeight: FontWeight.bold, letterSpacing: 2)),
        backgroundColor: SciFiTheme.panelBackground,
        iconTheme: const IconThemeData(color: SciFiTheme.cyanPrimary),
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [SciFiTheme.backgroundLight, SciFiTheme.backgroundDark],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Obx(() => ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: controller.messages.length,
                    itemBuilder: (context, index) {
                      final msg = controller.messages[index];
                      return Align(
                        alignment: msg.isUser ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12.0),
                          padding: const EdgeInsets.all(16.0),
                          constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                          decoration: BoxDecoration(
                            color: msg.isUser ? SciFiTheme.cyanDim.withAlpha(76) : SciFiTheme.panelBackground,
                            border: Border.all(color: msg.isUser ? SciFiTheme.cyanPrimary : SciFiTheme.textGrey.withAlpha(76)),
                            borderRadius: BorderRadius.circular(16).copyWith(
                              bottomLeft: msg.isUser ? const Radius.circular(16) : const Radius.circular(0),
                              bottomRight: !msg.isUser ? const Radius.circular(16) : const Radius.circular(0),
                            ),
                          ),
                          child: Text(
                            msg.text,
                            style: TextStyle(
                              color: msg.isUser ? SciFiTheme.cyanPrimary : SciFiTheme.textWhite,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      );
                    },
                  )),
            ),
            Obx(() => controller.isTyping.value
                ? const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(width: 16, height: 16, child: CircularProgressIndicator(color: SciFiTheme.cyanPrimary, strokeWidth: 2)),
                        SizedBox(width: 12),
                        Text('الذكاء الاصطناعي يحلل البيانات...', style: TextStyle(color: SciFiTheme.cyanPrimary)),
                      ]
                    )
                  )
                : const SizedBox()),
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: const BoxDecoration(
                color: SciFiTheme.panelBackground,
                border: Border(top: BorderSide(color: SciFiTheme.cyanDim, width: 1)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: textController,
                      style: const TextStyle(color: SciFiTheme.textWhite),
                      decoration: InputDecoration(
                        hintText: 'صف المشكلة أو اسأل المساعد الذكي...',
                        hintStyle: const TextStyle(color: SciFiTheme.textGrey),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.0),
                          borderSide: const BorderSide(color: SciFiTheme.cyanDim),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24.0),
                          borderSide: const BorderSide(color: SciFiTheme.cyanPrimary),
                        ),
                        filled: true,
                        fillColor: SciFiTheme.backgroundDark,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                      ),
                      onSubmitted: (val) {
                        controller.sendMessage(val);
                        textController.clear();
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: SciFiTheme.cyanDim.withAlpha(76),
                      shape: BoxShape.circle,
                      border: Border.all(color: SciFiTheme.cyanPrimary),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.send, color: SciFiTheme.cyanPrimary),
                      onPressed: () {
                        controller.sendMessage(textController.text);
                        textController.clear();
                      },
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}


