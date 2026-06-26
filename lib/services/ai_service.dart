import 'dart:convert';

import 'package:http/http.dart' as http;

class AiService {
  final String apiUrl = 'http://192.168.56.102:4000/api/qa';

  Future<String> sendMessage(String question) async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'question': question,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('サーバ通信エラー: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(utf8.decode(response.bodyBytes));

    return json['answer'] ?? '回答がありません';
  }
}