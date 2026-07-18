import 'package:browserless/browserless.dart';
import 'package:dotenv/dotenv.dart';

void main() async {
  var env = DotEnv(includePlatformEnvironment: true)..load();

  String? endpoint = env['BROWSERLESS_ENDPOINT'];
  String? token = env['BROWSERLESS_TOKEN'];

  if (endpoint == null || token == null) {
    print(
      'Please provide BROWSERLESS_ENDPOINT and BROWSERLESS_TOKEN via a .env file or system environment variables.',
    );
    return;
  }

  // Initialize the HTTP API
  final httpApi = BrowserlessHttpApi(baseUrl: endpoint, defaultToken: token);

  // Initialize the WebSocket API
  final wsApi = BrowserlessWebSocketApi(baseUrl: endpoint, defaultToken: token);

  // Example HTTP request: fetch active sessions
  try {
    final sessions = await httpApi.json.list();
    print('Active sessions count: ${sessions.length}');
  } catch (e) {
    print('Failed to get active sessions: $e');
  }

  // Example WebSocket connection
  try {
    final ws = wsApi.chromium();
    print('WebSocket connecting...');
    await ws.ready;
    print('WebSocket connected successfully!');
    await ws.sink.close();
  } catch (e) {
    print('WebSocket connection failed: $e');
  }
}
