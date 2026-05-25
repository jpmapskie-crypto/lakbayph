/// Template for AI configuration.
///
/// Copy this file to `ai_config.dart` and fill in your real API key.
/// The real file is gitignored — never commit it.
class AiConfig {
  AiConfig._();

  static const String endpoint = 'https://YOUR-RESOURCE.services.ai.azure.com';
  static const String apiKey = 'YOUR_AZURE_AI_KEY_HERE';
  static const String model = 'gpt-5.4';
  static const int maxCompletionTokens = 1024;

  static const String systemPrompt = '''
You are Lakbay AI, a Filipino-first travel and comfort assistant.
Be concise, helpful, and reply in friendly Taglish when appropriate.
''';
}
