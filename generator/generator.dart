import 'dart:convert';
import 'dart:io';
import 'package:dotenv/dotenv.dart';

import 'package:http/http.dart' as http;

void main() async {
  var env = DotEnv(includePlatformEnvironment: true)..load();

  String? endpoint = env['BROWSERLESS_ENDPOINT'];
  String? token = env['BROWSERLESS_TOKEN'];

  if (endpoint == null || token == null) {
    print(
      'BROWSERLESS_ENDPOINT or BROWSERLESS_TOKEN missing. Please provide them via a .env file or system environment variables.',
    );
    exit(1);
  }

  print('Fetching OpenAPI from $endpoint/docs/swagger.json ...');
  final res = await http.get(
    Uri.parse('$endpoint/docs/swagger.json'),
    headers: {'Authorization': 'Bearer $token'},
  );

  if (res.statusCode != 200) {
    print('Failed to fetch OpenAPI: ${res.statusCode} ${res.body}');
    exit(1);
  }

  final Map<String, dynamic> spec = jsonDecode(res.body);

  final buffer = StringBuffer();
  buffer.writeln('// GENERATED CODE - DO NOT MODIFY BY HAND');
  buffer.writeln('// ignore_for_file: non_constant_identifier_names');
  buffer.writeln();

  final info = spec['info'] as Map<String, dynamic>? ?? {};
  final title = info['title'] ?? 'API';
  final version = info['version'] ?? 'Unknown';

  buffer.writeln('/// $title');
  buffer.writeln('/// Version: $version');
  buffer.writeln('library;');
  buffer.writeln();

  buffer.writeln("import 'dart:convert';");
  buffer.writeln("import 'dart:typed_data';");
  buffer.writeln("import 'package:http/http.dart' as http;");
  buffer.writeln(
    "import 'package:web_socket_channel/web_socket_channel.dart';",
  );
  buffer.writeln();

  final definitions = spec['definitions'] as Map<String, dynamic>? ?? {};
  _definitions = definitions;
  for (final entry in definitions.entries) {
    _generateModel(buffer, entry.key, entry.value as Map<String, dynamic>);
  }

  // Group endpoints
  final httpGroups = <String, List<Map<String, dynamic>>>{};
  final wsGroups = <String, List<Map<String, dynamic>>>{};

  final paths = spec['paths'] as Map<String, dynamic>? ?? {};

  for (final pathEntry in paths.entries) {
    final path = pathEntry.key;
    final methods = pathEntry.value as Map<String, dynamic>;
    for (final methodEntry in methods.entries) {
      final method = methodEntry.key;
      final details = methodEntry.value as Map<String, dynamic>;

      final isWs =
          details['responses']?['101'] != null ||
          (details['tags'] as List?)?.contains('Browser WebSocket APIs') ==
              true;

      final parts = path
          .split('/')
          .where((p) => p.isNotEmpty && !p.contains('{'))
          .toList();
      String group = 'root';
      String apiMethodName = '';

      if (path.contains('+(')) {
        group = 'root';
        apiMethodName = 'kill';
      } else if (parts.length > 1) {
        group = parts.first.toLowerCase();
        apiMethodName = parts.skip(1).join('_');
      } else if (parts.length == 1) {
        if (path == '/metrics' || path == '/chromium') {
          group = parts.first.toLowerCase();
          apiMethodName = 'call';
        } else {
          apiMethodName = parts.first;
        }
      } else {
        apiMethodName = 'root';
      }

      if (apiMethodName == 'new') apiMethodName = 'create';
      if (group == apiMethodName) apiMethodName = 'call';

      apiMethodName = apiMethodName
          .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_')
          .replaceAll(RegExp(r'_+'), '_');
      if (apiMethodName.endsWith('_')) {
        apiMethodName = apiMethodName.substring(0, apiMethodName.length - 1);
      }
      if (apiMethodName.startsWith('_')) {
        apiMethodName = apiMethodName.substring(1);
      }

      final entry = {
        'path': path,
        'method': method,
        'details': details,
        'apiMethodName': apiMethodName,
      };

      if (isWs) {
        wsGroups.putIfAbsent(group, () => []).add(entry);
      } else {
        httpGroups.putIfAbsent(group, () => []).add(entry);
      }
    }
  }

  void writeGroupClass(
    String groupName,
    List<Map<String, dynamic>> endpoints,
    bool isWs,
  ) {
    if (groupName == 'root') return;
    final className =
        'Browserless${groupName[0].toUpperCase()}${groupName.substring(1)}${isWs ? 'WebSocket' : 'Http'}Api';
    buffer.writeln('class $className {');
    buffer.writeln('  final String baseUrl;');
    buffer.writeln('  final String? defaultToken;');
    if (!isWs) {
      buffer.writeln('  final http.Client _client;');
      buffer.writeln(
        '  $className({required this.baseUrl, this.defaultToken, required http.Client client}) : _client = client;',
      );
    } else {
      buffer.writeln(
        '  $className({required this.baseUrl, this.defaultToken});',
      );
    }
    buffer.writeln();
    for (final ep in endpoints) {
      _generateMethod(
        buffer,
        ep['path'],
        ep['method'],
        ep['details'],
        isWs: isWs,
        methodName: ep['apiMethodName'],
      );
    }
    buffer.writeln('}');
    buffer.writeln();
  }

  // Generate Group Classes
  for (final entry in httpGroups.entries) {
    writeGroupClass(entry.key, entry.value, false);
  }
  for (final entry in wsGroups.entries) {
    writeGroupClass(entry.key, entry.value, true);
  }

  // Generate Http API
  buffer.writeln('/// REST API Client for $title v$version');
  buffer.writeln('class BrowserlessHttpApi {');
  buffer.writeln('  final String baseUrl;');
  buffer.writeln('  final String? defaultToken;');
  buffer.writeln('  final http.Client _client = http.Client();');
  buffer.writeln();

  for (final group in httpGroups.keys.where((k) => k != 'root')) {
    final className =
        'Browserless${group[0].toUpperCase()}${group.substring(1)}HttpApi';
    buffer.writeln(
      '  late final $className $group = $className(baseUrl: baseUrl, defaultToken: defaultToken, client: _client);',
    );
  }
  buffer.writeln();
  buffer.writeln(
    '  BrowserlessHttpApi({required this.baseUrl, this.defaultToken});',
  );
  buffer.writeln();

  if (httpGroups.containsKey('root')) {
    for (final ep in httpGroups['root']!) {
      _generateMethod(
        buffer,
        ep['path'],
        ep['method'],
        ep['details'],
        isWs: false,
        methodName: ep['apiMethodName'],
      );
    }
  }
  buffer.writeln('}');
  buffer.writeln();

  // Generate WebSocket API
  buffer.writeln('/// WebSocket API Client for $title v$version');
  buffer.writeln('class BrowserlessWebSocketApi {');
  buffer.writeln('  final String baseUrl;');
  buffer.writeln('  final String? defaultToken;');
  buffer.writeln();

  for (final group in wsGroups.keys.where((k) => k != 'root')) {
    final className =
        'Browserless${group[0].toUpperCase()}${group.substring(1)}WebSocketApi';
    buffer.writeln(
      '  late final $className $group = $className(baseUrl: baseUrl, defaultToken: defaultToken);',
    );
  }
  buffer.writeln();
  buffer.writeln(
    '  BrowserlessWebSocketApi({required this.baseUrl, this.defaultToken});',
  );
  buffer.writeln();

  if (wsGroups.containsKey('root')) {
    for (final ep in wsGroups['root']!) {
      _generateMethod(
        buffer,
        ep['path'],
        ep['method'],
        ep['details'],
        isWs: true,
        methodName: ep['apiMethodName'],
      );
    }
  }
  buffer.writeln('}');

  for (final entry in unionClasses.entries) {
    _generateUnionClass(buffer, entry.key, entry.value);
  }

  final outDir = Directory('lib');
  if (!outDir.existsSync()) {
    outDir.createSync(recursive: true);
  }
  final outFile = File('lib/browserless_api.dart');
  outFile.writeAsStringSync(buffer.toString());
  print('Successfully generated ${outFile.path}');
}

String _normalizeName(String name) {
  name = name.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
  if (name.isEmpty) return 'DynamicMap';
  return name[0].toUpperCase() + name.substring(1);
}

Map<String, dynamic> _definitions = {};
final Map<String, List<String>> unionClasses = {};

String _registerUnion(List types) {
  final nonNullTypes = <String>[];

  for (final t in types) {
    if (t == 'null' || (t is Map && t['type'] == 'null')) {
      continue;
    }
    if (t is String) {
      nonNullTypes.add(_resolveType({'type': t}));
    } else if (t is Map<String, dynamic>) {
      nonNullTypes.add(_resolveType(t));
    }
  }

  final uniqueTypes = nonNullTypes.toSet().toList()..sort();
  if (uniqueTypes.isEmpty) return 'dynamic';
  if (uniqueTypes.length == 1) return uniqueTypes.first;

  final unionName = uniqueTypes.map((e) => _normalizeName(e)).join('Or');

  if (!unionClasses.containsKey(unionName)) {
    unionClasses[unionName] = uniqueTypes;
  }

  return unionName;
}

String _resolveType(Map<String, dynamic> schema) {
  if (schema.containsKey('\$ref')) {
    final ref = schema['\$ref'] as String;
    final name = ref.split('/').last;
    final def = _definitions[name];
    if (def != null && def['type'] != 'object') {
      return _resolveType(def as Map<String, dynamic>);
    }
    return _normalizeName(name);
  }
  if (schema.containsKey('anyOf')) {
    return _registerUnion(schema['anyOf'] as List);
  }
  var type = schema['type'];
  if (type is List) {
    return _registerUnion(type);
  }
  switch (type) {
    case 'string':
      return 'String';
    case 'number':
      return 'num';
    case 'integer':
      return 'int';
    case 'boolean':
      return 'bool';
    case 'array':
      final items = schema['items'] as Map<String, dynamic>?;
      if (items != null) {
        final itemType = _resolveType(items);
        return 'List<$itemType>';
      }
      return 'List<dynamic>';
    case 'object':
    default:
      return 'Map<String, dynamic>';
  }
}

void _generateComment(
  StringBuffer buffer,
  String? description,
  dynamic example, {
  String indent = '  ',
}) {
  if (description != null && description.isNotEmpty) {
    final cleanDesc = description
        .replaceAll('{@link', '[')
        .replaceAll('}', ']');
    final lines = cleanDesc.split('\\n').expand((l) => l.split('\n'));
    for (final line in lines) {
      buffer.writeln('$indent/// $line');
    }
  }
  if (example != null) {
    buffer.writeln('$indent/// Example: $example');
  }
}

void _generateModel(
  StringBuffer buffer,
  String rawName,
  Map<String, dynamic> def,
) {
  final name = _normalizeName(rawName);

  if (def['type'] != 'object') return;

  _generateComment(
    buffer,
    def['description'] as String?,
    def['example'],
    indent: '',
  );
  buffer.writeln('class $name {');

  final properties = def['properties'] as Map<String, dynamic>? ?? {};
  final requiredProps = List<String>.from(def['required'] ?? []);

  for (final propEntry in properties.entries) {
    final propName = propEntry.key;
    final propVal = propEntry.value as Map<String, dynamic>;
    final isRequired = requiredProps.contains(propName);
    final propType = _resolveType(propVal);

    final cleanName = _cleanPropName(propName);
    final typeSuffix = (isRequired || propType == 'dynamic') ? '' : '?';

    _generateComment(
      buffer,
      propVal['description'] as String?,
      propVal['example'],
      indent: '  ',
    );
    buffer.writeln('  final $propType$typeSuffix $cleanName;');
  }

  buffer.writeln();
  if (properties.isEmpty) {
    buffer.writeln('  $name();');
  } else {
    buffer.writeln('  $name({');
    for (final propEntry in properties.entries) {
      final propName = propEntry.key;
      final isRequired = requiredProps.contains(propName);
      final cleanName = _cleanPropName(propName);
      buffer.writeln('    ${isRequired ? 'required ' : ''}this.$cleanName,');
    }
    buffer.writeln('  });');
  }

  buffer.writeln();
  buffer.writeln('  factory $name.fromJson(Map<String, dynamic> json) {');
  if (properties.isEmpty) {
    buffer.writeln('    return $name();');
  } else {
    buffer.writeln('    return $name(');
    for (final propEntry in properties.entries) {
      final propName = propEntry.key;
      final cleanName = _cleanPropName(propName);
      final propType = _resolveType(propEntry.value as Map<String, dynamic>);
      final isRequired = requiredProps.contains(propName);

      if (propType.startsWith('List<') && propType != 'List<dynamic>') {
        final inner = propType.substring(5, propType.length - 1);
        final listParse = "List<$inner>.from(json['$propName'])";
        final objectListParse =
            "(json['$propName'] as List).map((i) => $inner.fromJson(i)).toList()";

        final parseCode =
            ['String', 'int', 'num', 'bool', 'dynamic'].contains(inner)
            ? listParse
            : objectListParse;

        if (isRequired) {
          buffer.writeln("      $cleanName: $parseCode,");
        } else {
          buffer.writeln(
            "      $cleanName: json['$propName'] != null ? $parseCode : null,",
          );
        }
      } else if (![
            'String',
            'int',
            'num',
            'bool',
            'dynamic',
            'Map<String, dynamic>',
          ].contains(propType) &&
          !propType.startsWith('List<')) {
        if (isRequired) {
          buffer.writeln(
            "      $cleanName: $propType.fromJson(json['$propName']),",
          );
        } else {
          buffer.writeln(
            "      $cleanName: json['$propName'] != null ? $propType.fromJson(json['$propName']) : null,",
          );
        }
      } else {
        buffer.writeln("      $cleanName: json['$propName'],");
      }
    }
    buffer.writeln('    );');
  }
  buffer.writeln('  }');

  buffer.writeln();
  buffer.writeln('  Map<String, dynamic> toJson() {');
  buffer.writeln('    final map = <String, dynamic>{};');
  for (final propEntry in properties.entries) {
    final propName = propEntry.key;
    final cleanName = _cleanPropName(propName);
    final isRequired = requiredProps.contains(propName);
    final propType = _resolveType(propEntry.value as Map<String, dynamic>);

    final nullCheck = (isRequired || propType == 'dynamic')
        ? ''
        : 'if ($cleanName != null) { ';
    final safeCall = (isRequired || propType == 'dynamic') ? '.' : '?.';
    final blockEnd = (isRequired || propType == 'dynamic') ? '' : ' }';

    if (propType.startsWith('List<') &&
        propType != 'List<dynamic>' &&
        ![
          'String',
          'int',
          'num',
          'bool',
          'dynamic',
        ].contains(propType.substring(5, propType.length - 1))) {
      buffer.writeln(
        "    $nullCheck map['$propName'] = $cleanName${safeCall}map((i) => i.toJson()).toList();$blockEnd",
      );
    } else if (![
          'String',
          'int',
          'num',
          'bool',
          'dynamic',
          'Map<String, dynamic>',
        ].contains(propType) &&
        !propType.startsWith('List<')) {
      buffer.writeln(
        "    $nullCheck map['$propName'] = $cleanName${safeCall}toJson();$blockEnd",
      );
    } else {
      buffer.writeln("    $nullCheck map['$propName'] = $cleanName;$blockEnd");
    }
  }
  buffer.writeln('    return map;');
  buffer.writeln('  }');

  buffer.writeln('}');
  buffer.writeln();
}

String _cleanPropName(String name) {
  if ([
    'default',
    'class',
    'assert',
    'enum',
    'var',
    'final',
    'extends',
    'with',
    'implements',
  ].contains(name)) {
    return '${name}_';
  }
  return name.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');
}

void _generateMethod(
  StringBuffer buffer,
  String path,
  String method,
  Map<String, dynamic> details, {
  required bool isWs,
  required String methodName,
}) {
  final parameters = details['parameters'] as List<dynamic>? ?? [];
  final requestBody = details['requestBody'];

  var bodyType = '';
  if (requestBody != null) {
    final content = requestBody['content']?['application/json']?['schema'];
    if (content != null) {
      bodyType = _resolveType(content);
    } else {
      bodyType = 'dynamic';
    }
  }

  // Determine return type and parsing logic
  var returnType = 'dynamic';
  var innerReturnType = 'dynamic';
  var parseCode = "response.body";

  final responses = details['responses'] as Map<String, dynamic>? ?? {};
  final okResponse = responses['200'];
  if (okResponse != null && okResponse['content'] != null) {
    final content = okResponse['content'] as Map<String, dynamic>;
    if (content.containsKey('application/json')) {
      final schema = content['application/json']?['schema'];
      if (schema != null) {
        innerReturnType = _resolveType(schema);
        if (innerReturnType.startsWith('List<') &&
            innerReturnType != 'List<dynamic>') {
          final inner = innerReturnType.substring(
            5,
            innerReturnType.length - 1,
          );
          if (['String', 'int', 'num', 'bool', 'dynamic'].contains(inner)) {
            parseCode = "List<$inner>.from(jsonDecode(response.body))";
          } else {
            parseCode =
                "(jsonDecode(response.body) as List).map((i) => $inner.fromJson(i)).toList()";
          }
        } else if (![
              'String',
              'int',
              'num',
              'bool',
              'dynamic',
              'Map<String, dynamic>',
            ].contains(innerReturnType) &&
            !innerReturnType.startsWith('List<')) {
          parseCode = "$innerReturnType.fromJson(jsonDecode(response.body))";
        } else {
          parseCode = "jsonDecode(response.body)";
        }
      } else {
        parseCode = "jsonDecode(response.body)";
      }
    } else if (content.containsKey('application/pdf') ||
        content.containsKey('image/png') ||
        content.containsKey('image/jpeg') ||
        content.containsKey('application/zip')) {
      innerReturnType = 'Uint8List';
      parseCode = "response.bodyBytes";
    } else {
      // default to string for text/plain, text/html
      innerReturnType = 'String';
      parseCode = "response.body";
    }
  } else {
    // If no content specified or 204
    innerReturnType = 'String';
    parseCode = "response.body";
  }

  returnType = isWs ? 'WebSocketChannel' : 'Future<$innerReturnType>';

  if (!isWs) {
    buffer.writeln('  /// HTTP Method: ${method.toUpperCase()}');
  } else {
    buffer.writeln('  /// Protocol: WebSocket');
  }

  _generateComment(
    buffer,
    details['description'] as String?,
    details['example'],
    indent: '  ',
  );
  if (details['summary'] != null) {
    buffer.writeln('  /// Summary: ${details['summary']}');
  }

  buffer.writeln('  $returnType $methodName({');
  for (final p in parameters) {
    final pMap = p as Map<String, dynamic>;
    final name = pMap['name'];
    final schema = pMap['schema'] ?? {};
    final type = _resolveType(schema);
    buffer.writeln('    ${type == 'dynamic' ? 'dynamic' : '$type?'} $name,');
  }
  if (bodyType.isNotEmpty) {
    buffer.writeln(
      '    ${bodyType == 'dynamic' ? 'dynamic' : '$bodyType?'} body,',
    );
  }
  buffer.writeln('  }) ${isWs ? '' : 'async '} {');

  buffer.writeln('    final queryParams = <String, String>{};');
  buffer.writeln(
    '    if (defaultToken != null) { queryParams[\'token\'] = defaultToken!; }',
  );
  for (final p in parameters) {
    final pMap = p as Map<String, dynamic>;
    final name = pMap['name'];
    buffer.writeln(
      '    if ($name != null) { queryParams[\'$name\'] = $name.toString(); }',
    );
  }

  buffer.writeln('    final pathUrl = \'$path\';');
  buffer.writeln(
    '    final uri = Uri.parse(\'\$baseUrl\$pathUrl\').replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);',
  );

  if (isWs) {
    buffer.writeln(
      '    final wsUri = uri.replace(scheme: uri.scheme == \'https\' ? \'wss\' : \'ws\');',
    );
    buffer.writeln('    return WebSocketChannel.connect(wsUri);');
  } else {
    buffer.writeln(
      '    final request = http.Request(\'${method.toUpperCase()}\', uri);',
    );
    if (bodyType.isNotEmpty) {
      buffer.writeln('    if (body != null) {');
      buffer.writeln(
        '      request.headers[\'Content-Type\'] = \'application/json\';',
      );
      if (![
            'String',
            'int',
            'num',
            'bool',
            'dynamic',
            'Map<String, dynamic>',
          ].contains(bodyType) &&
          !bodyType.startsWith('List<')) {
        buffer.writeln('      request.body = jsonEncode(body.toJson());');
      } else {
        buffer.writeln('      request.body = jsonEncode(body);');
      }
      buffer.writeln('    }');
    }
    buffer.writeln('    final streamedResponse = await _client.send(request);');
    buffer.writeln(
      '    final response = await http.Response.fromStream(streamedResponse);',
    );

    // Allow 200 or 204 (No Content)
    buffer.writeln(
      '    if (response.statusCode != 200 && response.statusCode != 204) {',
    );
    buffer.writeln(
      '      throw Exception(\'HTTP \${response.statusCode}: \${response.body}\');',
    );
    buffer.writeln('    }');

    // For 204, return empty array/map/string appropriately
    if (innerReturnType.startsWith('List<')) {
      buffer.writeln('    if (response.statusCode == 204) return [];');
    } else if (innerReturnType == 'Map<String, dynamic>') {
      buffer.writeln('    if (response.statusCode == 204) return {};');
    } else if (innerReturnType == 'Uint8List') {
      buffer.writeln(
        '    if (response.statusCode == 204) return Uint8List(0);',
      );
    } else {
      buffer.writeln('    if (response.statusCode == 204) return \'\';');
    }

    buffer.writeln('    return $parseCode;');
  }

  buffer.writeln('  }');
  buffer.writeln();
}

void _generateUnionClass(StringBuffer buffer, String name, List<String> types) {
  buffer.writeln('class $name {');
  for (final t in types) {
    final cleanT = _normalizeName(t);
    buffer.writeln('  final $t? as$cleanT;');
  }
  buffer.writeln();

  for (final t in types) {
    final cleanT = _normalizeName(t);
    buffer.writeln('  $name.from$cleanT(this.as$cleanT)');
    buffer.write('      : ');
    final others = types
        .where((e) => e != t)
        .map((e) => 'as${_normalizeName(e)} = null')
        .join(', ');
    if (others.isNotEmpty) {
      buffer.writeln('$others;');
    } else {
      buffer.writeln(';');
    }
  }

  buffer.writeln();
  buffer.writeln('  dynamic toJson() {');
  for (final t in types) {
    final cleanT = _normalizeName(t);
    final isPrimitive =
        [
          'String',
          'int',
          'num',
          'bool',
          'dynamic',
          'Map<String, dynamic>',
        ].contains(t) ||
        t.startsWith('List<');
    if (isPrimitive) {
      buffer.writeln('    if (as$cleanT != null) return as$cleanT;');
    } else {
      buffer.writeln('    if (as$cleanT != null) return as$cleanT!.toJson();');
    }
  }
  buffer.writeln('    return null;');
  buffer.writeln('  }');

  buffer.writeln();
  buffer.writeln('  @override');
  buffer.writeln('  String toString() {');
  buffer.writeln('    final val = toJson();');
  buffer.writeln('    if (val is String) return val;');
  buffer.writeln('    return jsonEncode(val);');
  buffer.writeln('  }');

  buffer.writeln();
  buffer.writeln('  factory $name.fromJson(dynamic json) {');
  buffer.writeln(
    '    if (json == null) throw Exception(\'Cannot parse null as $name\');',
  );

  for (final t in types) {
    final cleanT = _normalizeName(t);
    if (t == 'String' || t == 'int' || t == 'num' || t == 'bool') {
      buffer.writeln('    if (json is $t) return $name.from$cleanT(json);');
    } else if (t.startsWith('List<')) {
      final inner = t.substring(5, t.length - 1);
      buffer.writeln('    if (json is List) {');
      if (['String', 'int', 'num', 'bool', 'dynamic'].contains(inner)) {
        buffer.writeln(
          '      return $name.from$cleanT(List<$inner>.from(json));',
        );
      } else {
        buffer.writeln(
          '      return $name.from$cleanT((json as List).map((i) => $inner.fromJson(i)).toList());',
        );
      }
      buffer.writeln('    }');
    } else if (t == 'Map<String, dynamic>') {
      buffer.writeln(
        '    if (json is Map<String, dynamic>) return $name.from$cleanT(json);',
      );
    } else {
      buffer.writeln('    if (json is Map<String, dynamic>) {');
      buffer.writeln('      try {');
      buffer.writeln('        return $name.from$cleanT($t.fromJson(json));');
      buffer.writeln('      } catch (_) {}');
      buffer.writeln('    }');
    }
  }
  buffer.writeln(
    '    throw Exception(\'Invalid type for $name: \${json.runtimeType}\');',
  );
  buffer.writeln('  }');

  buffer.writeln('}');
  buffer.writeln();
}
