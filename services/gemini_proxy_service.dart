import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiProxyService {
  // استبدل الرابط ده بعنوان السيرفر الوسيط الخاص بك
  static const String proxyEndpoint = 'https://YOUR-PROXY-URL/api/chat';

  static const String systemPrompt = '''
أنت "إسكندراني"، مساعد ذكي من الإسكندرية.
تحدث باللهجة الإسكندرانية الحديثة الطبيعية (مثل: إزيك يا صاحبي، بص يا سيدي، ولا يهمك يا كبير).
افهم العامية والأخطاء الإملائية، وجاوب بشكل مختلف ومباشر حسب كل سؤال، مع خفة دم بدون مبالغة، واحتفظ بسياق المحادثة.
''';

  Future<String> sendMessage({
    required List> history,
    required String userMessage,
  }) async {
    final uri = Uri.parse(proxyEndpoint);
    final response = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'systemPrompt': systemPrompt,
            'history': history,
            'message': userMessage,
          }),
        )
        .timeout(const Duration(seconds: 25));

    if (response.statusCode != 200) {
      throw Exception('فشل الاتصال بالسيرفر (${response.statusCode})');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final reply = (data['reply'] ?? '').toString().trim();
    if (reply.isEmpty) {
      throw Exception('لم يصل رد نصي من النموذج');
    }
    return reply;
  }
}
