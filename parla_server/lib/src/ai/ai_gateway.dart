import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

/// A language model that answers with JSON. Replaced in tests.
abstract class AiGateway {
  /// The model's answer to [user] under [system], following the JSON
  /// [schema]; `null` when the provider could not be reached or did not
  /// answer with JSON.
  Future<Map<String, Object?>?> json({
    required String system,
    required String user,
    required String schemaName,
    required Map<String, Object?> schema,
    int maxTokens = 4000,
    double temperature = 0.4,
  });
}

/// The Anacan AI gateway (OpenAI-compatible chat completions on AWS
/// Bedrock, Frankfurt). The key comes from the passwords
/// (`anacanAiKey`, in production from Secrets Manager) and never leaves
/// the server. Requests and answers are not logged: they hold health
/// answers.
class AnacanAiGateway implements AiGateway {
  AnacanAiGateway({
    required this._key,
    required this.model,
    this.base = defaultBase,
    http.Client? client,
    // Inside the load balancer's 60-second idle timeout and the app's
    // 70-second call timeout, so the app gets "ai.unavailable" instead of
    // a dropped connection.
    this.timeout = const Duration(seconds: 55),
  }) : _client = client ?? http.Client();

  static const defaultBase =
      'https://rlyzp4nsogvrsat6wja2adu7ti0lspdy.lambda-url.eu-central-1.on.aws/v1';

  final String _key;
  final String model;
  final String base;
  final Duration timeout;
  final http.Client _client;

  @override
  Future<Map<String, Object?>?> json({
    required String system,
    required String user,
    required String schemaName,
    required Map<String, Object?> schema,
    int maxTokens = 4000,
    double temperature = 0.4,
  }) async {
    try {
      final res = await _client
          .post(
            Uri.parse('$base/chat/completions'),
            headers: {
              'Authorization': 'Bearer $_key',
              'content-type': 'application/json',
            },
            body: jsonEncode({
              'model': model,
              'max_tokens': maxTokens,
              'temperature': temperature,
              'response_format': {
                'type': 'json_schema',
                'json_schema': {'name': schemaName, 'schema': schema},
              },
              'messages': [
                {'role': 'system', 'content': system},
                {'role': 'user', 'content': user},
              ],
            }),
          )
          .timeout(timeout);
      if (res.statusCode != 200) {
        // Only the status: the body may echo the request.
        stderr.writeln('ai: provider answered ${res.statusCode}');
        return null;
      }
      final body = jsonDecode(utf8.decode(res.bodyBytes));
      final content =
          (((body as Map)['choices'] as List).first
              as Map)['message']['content'];
      final out = jsonDecode(content as String);
      return out is Map<String, Object?> ? out : null;
    } on Object catch (e) {
      stderr.writeln('ai: request failed (${e.runtimeType})');
      return null;
    }
  }
}
