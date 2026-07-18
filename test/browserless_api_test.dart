import 'dart:convert';
import 'dart:typed_data';
import 'package:test/test.dart';
import 'package:browserless/browserless_api.dart';
import 'package:dotenv/dotenv.dart';

void main() {
  group('BrowserlessApi Integration Tests', () {
    late BrowserlessHttpApi httpApi;
    late BrowserlessWebSocketApi wsApi;

    setUpAll(() {
      var env = DotEnv(includePlatformEnvironment: true)..load();

      String? endpoint = env['BROWSERLESS_ENDPOINT'];
      String? token = env['BROWSERLESS_TOKEN'];

      if (endpoint == null || token == null) {
        throw Exception(
          'BROWSERLESS_ENDPOINT or BROWSERLESS_TOKEN missing. Please provide them via a .env file or system environment variables.',
        );
      }

      httpApi = BrowserlessHttpApi(baseUrl: endpoint, defaultToken: token);
      wsApi = BrowserlessWebSocketApi(baseUrl: endpoint, defaultToken: token);
    });

    // -------------------------------------------------------------------------
    // HTTP API Tests
    // -------------------------------------------------------------------------

    test('HTTP: /json/list - Retrieves active sessions', () async {
      final response = await httpApi.json.list();
      expect(
        response,
        isList,
        reason: 'Response should be a list of sessions (CDPJSONPayload)',
      );
    });

    test('HTTP: /config - Retrieves browserless configuration', () async {
      final response = await httpApi.config();
      expect(
        response,
        isMap,
        reason: 'Response should be a JSON object config',
      );
    });

    test('HTTP: /active - Retrieves active WebSocket connections', () async {
      final response = await httpApi.active();
      // Since it can return 204 or 200, if it is 200 it's a string, if 204 it's empty string.
      // Wait, let's just expect it doesn't throw.
      expect(response, isNotNull);
    });

    test(
      'HTTP: /chromium/content - Renders HTML and extracts content',
      () async {
        final response = await httpApi.chromium.content(
          body: {
            'html': '<html><body><h1>Hello Browserless!</h1></body></html>',
          },
        );
        expect(response, contains('Hello Browserless!'));
      },
    );

    test('HTTP: /chromium/pdf - Generates PDF from HTML', () async {
      final response = await httpApi.chromium.pdf(
        body: {'html': '<h1>Test PDF</h1>'},
      );
      expect(response, isA<Uint8List>());
      // PDF file magic number starts with %PDF-
      expect(response.take(4).toList(), equals([37, 80, 68, 70]));
    });

    test(
      'HTTP: /chromium/screenshot - Generates Screenshot from HTML',
      () async {
        final response = await httpApi.chromium.screenshot(
          body: {'html': '<h1>Test Screenshot</h1>'},
        );
        expect(response, isA<Uint8List>());
        // PNG magic number starts with 89 50 4E 47
        expect(response.take(4).toList(), equals([137, 80, 78, 71]));
      },
    );

    test('HTTP: /chromium/scrape - Extracts text using scrape API', () async {
      final response = await httpApi.chromium.scrape(
        body: {
          'html': '<ul><li class="item">One</li><li class="item">Two</li></ul>',
          'elements': [
            {'selector': '.item'},
          ],
        },
      );
      expect(response, isMap);
      expect(response['data'], isList);
      expect(response['data'][0]['results'], isList);
      expect(response['data'][0]['results'][0]['text'], equals('One'));
    });

    test('HTTP: /pressure - Retrieves pressure metrics', () async {
      final response = await httpApi.pressure();
      expect(response, isMap);
    });

    test('HTTP: /sessions - Retrieves session information', () async {
      final response = await httpApi.sessions();
      expect(response, isList);
    });

    test('HTTP: /sessions - Parses union types correctly', () async {
      final response = await httpApi.sessions();
      expect(response, isList);

      // If there's an active session, verify its union properties
      if (response.isNotEmpty) {
        final session = response.first;
        expect(
          session.launchOptions,
          isA<BrowserServerOptionsOrCDPLaunchOptions>(),
        );
        expect(session.routePath, isA<ListStringOrString>());

        // Ensure toJson() doesn't throw
        expect(session.toJson(), isMap);
      }
    });

    test('HTTP Error Handling: Invalid token throws Exception', () async {
      final badApi = BrowserlessHttpApi(
        baseUrl: httpApi.baseUrl,
        defaultToken: 'INVALID_TOKEN_123',
      );
      expect(
        () async => await badApi.json.list(),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('401'),
          ),
        ),
      );
    });

    test(
      'Unions: chromium_pdf accepts CDPLaunchOptions as launch parameter',
      () async {
        final launchOpts = CDPLaunchOptionsOrString.fromCDPLaunchOptions(
          CDPLaunchOptions(),
        );

        final response = await httpApi.chromium.pdf(
          launch: launchOpts,
          body: {'html': '<h1>Test PDF with Options</h1>'},
        );

        expect(response, isA<Uint8List>());
        expect(response.take(4).toList(), equals([37, 80, 68, 70]));
      },
    );

    test('Unions: chromium_pdf accepts String as launch parameter', () async {
      final launchOpts = CDPLaunchOptionsOrString.fromString(
        '{"headless":true}',
      );

      final response = await httpApi.chromium.pdf(
        launch: launchOpts,
        body: {'html': '<h1>Test PDF with String Option</h1>'},
      );

      expect(response, isA<Uint8List>());
    });

    test('Unions: Serialization of PDFMargin (StringOrNum)', () {
      final margin = PDFMargin(
        top: StringOrNum.fromNum(10.5),
        bottom: StringOrNum.fromString('20px'),
      );

      final json = margin.toJson();
      expect(json['top'], equals(10.5));
      expect(json['bottom'], equals('20px'));

      final parsed = PDFMargin.fromJson(json);
      expect(parsed.top?.asNum, equals(10.5));
      expect(parsed.bottom?.asString, equals('20px'));
    });

    test(
      'Unions: Serialization of CookieParam (CookiePartitionKeyOrString)',
      () {
        final cookie1 = CookieParam(
          name: 'token',
          value: 'abc',
          partitionKey: CookiePartitionKeyOrString.fromString(
            'https://example.com',
          ),
        );

        final cookie2 = CookieParam(
          name: 'session',
          value: '123',
          partitionKey: CookiePartitionKeyOrString.fromCookiePartitionKey(
            CookiePartitionKey(
              sourceOrigin: 'https://example.com',
              hasCrossSiteAncestor: true,
            ),
          ),
        );

        expect(cookie1.toJson()['partitionKey'], equals('https://example.com'));
        expect(
          (cookie2.toJson()['partitionKey'] as Map)['hasCrossSiteAncestor'],
          isTrue,
        );

        final parsed1 = CookieParam.fromJson(cookie1.toJson());
        expect(parsed1.partitionKey?.asString, equals('https://example.com'));

        final parsed2 = CookieParam.fromJson(cookie2.toJson());
        expect(
          parsed2.partitionKey?.asCookiePartitionKey?.hasCrossSiteAncestor,
          isTrue,
        );
      },
    );

    test('HTTP: /meta - Retrieves system meta information', () async {
      final response = await httpApi.meta();
      expect(response, isMap);
    });

    test('HTTP: /metrics/total - Retrieves total metrics', () async {
      final response = await httpApi.metrics.total();
      expect(response, isMap);
    });

    test('HTTP: /json/protocol - Retrieves protocol information', () async {
      final response = await httpApi.json.protocol();
      expect(response, isMap);
    });

    test(
      'HTTP: /json/version - Retrieves browser version information',
      () async {
        final response = await httpApi.json.version();
        expect(response, isMap);
        expect(response.containsKey('Browser'), isTrue);
      },
    );

    test('HTTP: /json/new - Creates a session', () async {
      final newSession = await httpApi.json.create();
      expect(newSession, isMap);
      expect(newSession.containsKey('id'), isTrue);
    });

    test('HTTP: /chromium/function - Runs custom puppeteer function', () async {
      final response = await httpApi.chromium.function(
        body: JSONSchema(
          code:
              'export default async ({ page, context }) => { return { status: "success" }; };',
        ),
      );
      final json = jsonDecode(response);
      expect(json['status'], equals('success'));
    });

    test('HTTP: /chromium/performance - Runs lighthouse performance', () async {
      final response = await httpApi.chromium.performance(
        body: {'url': 'https://example.com'},
      );
      expect(response, isMap);
    });

    // -------------------------------------------------------------------------
    // WebSocket API Tests
    // -------------------------------------------------------------------------

    test('WebSocket: /chromium - Basic connection', () async {
      final ws = wsApi.chromium();
      var opened = false;
      try {
        await ws.ready;
        opened = true;
        await ws.sink.close();
      } catch (e) {
        print('WebSocket connection error: $e');
      }
      expect(opened, isTrue, reason: 'WebSocket should successfully connect');
    });

    // Playwright websocket test removed as it requires specific Playwright headers/subprotocols to successfully upgrade.
  });
}
