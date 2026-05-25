import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config/ai_config.dart';

/// Service for calling Azure AI Foundry (OpenAI-compatible) chat completions.
class AzureAiService {
  AzureAiService._();
  static final AzureAiService instance = AzureAiService._();

  /// Sends a list of chat messages and returns the assistant's reply text.
  ///
  /// [history] should be a list of maps with `role` ('user' | 'assistant' | 'system')
  /// and `content` (string).
  Future<String> chat(List<Map<String, String>> history) async {
    final uri = Uri.parse('${AiConfig.endpoint}/openai/v1/chat/completions');

    // Prepend system prompt if not already present.
    final messages = <Map<String, String>>[
      if (history.isEmpty || history.first['role'] != 'system')
        {'role': 'system', 'content': AiConfig.systemPrompt},
      ...history,
    ];

    final body = jsonEncode({
      'messages': messages,
      'model': AiConfig.model,
      'max_completion_tokens': AiConfig.maxCompletionTokens,
      'reasoning_effort': 'low',
    });

    try {
      final response = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${AiConfig.apiKey}',
              'api-key': AiConfig.apiKey,
            },
            body: body,
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final choices = data['choices'] as List<dynamic>?;
        if (choices == null || choices.isEmpty) {
          return 'Sorry, walang response. Subukan ulit?';
        }
        final message = choices.first['message'] as Map<String, dynamic>?;
        final content = message?['content'] as String?;
        return content?.trim() ??
            'Sorry, hindi ko maintindihan. Subukan ulit ang tanong?';
      } else {
        return _formatError(response.statusCode, response.body);
      }
    } catch (e) {
      return 'Hmm, may problema sa koneksyon. Pakisubukan ulit in a moment.';
    }
  }

  String _formatError(int code, String body) {
    // Try to parse Azure's structured error to detect content filter triggers.
    try {
      final data = jsonDecode(body) as Map<String, dynamic>;
      final err = data['error'] as Map<String, dynamic>?;
      final msg = err?['message'] as String? ?? '';
      final innerCode = err?['code'] as String? ?? '';

      if (msg.toLowerCase().contains('content filter') ||
          msg.toLowerCase().contains('content management') ||
          innerCode.toLowerCase().contains('content_filter')) {
        return "Sorry, I can't reply to that one — yung tanong mo na-flag ng safety filter. "
            "Try rephrasing it or ask something else, like:\n\n"
            "- *Plan a Tagaytay weekend*\n"
            "- *Best food spots in Cubao*\n"
            "- *Safe parking near BGC*";
      }

      if (code == 401 || code == 403) {
        return 'Authentication issue with the AI service. Please check the API key in settings.';
      }
      if (code == 429) {
        return 'Sandali lang — too many requests. Try again in a few seconds.';
      }
      if (code >= 500) {
        return 'The AI service is having a moment. Pakisubukan ulit in a bit.';
      }
      return msg.isNotEmpty
          ? "Sorry, hindi ako makakareply ngayon ($code). $msg"
          : 'Sorry, may issue sa AI service ($code). Try again?';
    } catch (_) {
      return 'Sorry, may issue sa AI service ($code). Pakisubukan ulit.';
    }
  }
}
