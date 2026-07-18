// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: non_constant_identifier_names

/// Browserless
/// Version: 2.55.0
library;

import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:web_socket_channel/web_socket_channel.dart';

class FrameAddScriptTagOptions {
  /// URL of the script to be added.
  final String? url;

  /// Path to a JavaScript file to be injected into the frame.
  final String? path;

  /// JavaScript to be injected into the frame.
  final String? content;

  /// Sets the `type` of the script. Use `module` in order to load an ES2015 module.
  final String? type;

  /// Sets the `id` of the script.
  final String? id;

  FrameAddScriptTagOptions({
    this.url,
    this.path,
    this.content,
    this.type,
    this.id,
  });

  factory FrameAddScriptTagOptions.fromJson(Map<String, dynamic> json) {
    return FrameAddScriptTagOptions(
      url: json['url'],
      path: json['path'],
      content: json['content'],
      type: json['type'],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (url != null) {
      map['url'] = url;
    }
    if (path != null) {
      map['path'] = path;
    }
    if (content != null) {
      map['content'] = content;
    }
    if (type != null) {
      map['type'] = type;
    }
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }
}

class FrameAddStyleTagOptions {
  /// the URL of the CSS file to be added.
  final String? url;

  /// The path to a CSS file to be injected into the frame.
  final String? path;

  /// Raw CSS content to be injected into the frame.
  final String? content;

  FrameAddStyleTagOptions({this.url, this.path, this.content});

  factory FrameAddStyleTagOptions.fromJson(Map<String, dynamic> json) {
    return FrameAddStyleTagOptions(
      url: json['url'],
      path: json['path'],
      content: json['content'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (url != null) {
      map['url'] = url;
    }
    if (path != null) {
      map['path'] = path;
    }
    if (content != null) {
      map['content'] = content;
    }
    return map;
  }
}

class Credentials {
  final String username;
  final String password;

  Credentials({required this.username, required this.password});

  factory Credentials.fromJson(Map<String, dynamic> json) {
    return Credentials(username: json['username'], password: json['password']);
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['username'] = username;
    map['password'] = password;
    return map;
  }
}

/// Cookie parameter object used to set cookies in the page-level cookies
/// API.
class CookieParam {
  /// Cookie name.
  final String name;

  /// Cookie value.
  final String value;

  /// The request-URI to associate with the setting of the cookie. This value can affect
  /// the default domain, path, and source scheme values of the created cookie.
  final String? url;

  /// Cookie domain.
  final String? domain;

  /// Cookie path.
  final String? path;

  /// True if cookie is secure.
  final bool? secure;

  /// True if cookie is http-only.
  final bool? httpOnly;

  /// Cookie SameSite type.
  final String? sameSite;

  /// Cookie expiration date, session cookie if not set
  final num? expires;

  /// Cookie Priority. Supported only in Chrome.
  final String? priority;

  /// Cookie source scheme type. Supported only in Chrome.
  final String? sourceScheme;

  /// Cookie partition key. In Chrome, it matches the top-level site the
  /// partitioned cookie is available in. In Firefox, it matches the
  /// source origin in the
  /// [ https://w3c.github.io/webdriver-bidi/#type-storage-PartitionKey PartitionKey].
  final CookiePartitionKeyOrString? partitionKey;

  CookieParam({
    required this.name,
    required this.value,
    this.url,
    this.domain,
    this.path,
    this.secure,
    this.httpOnly,
    this.sameSite,
    this.expires,
    this.priority,
    this.sourceScheme,
    this.partitionKey,
  });

  factory CookieParam.fromJson(Map<String, dynamic> json) {
    return CookieParam(
      name: json['name'],
      value: json['value'],
      url: json['url'],
      domain: json['domain'],
      path: json['path'],
      secure: json['secure'],
      httpOnly: json['httpOnly'],
      sameSite: json['sameSite'],
      expires: json['expires'],
      priority: json['priority'],
      sourceScheme: json['sourceScheme'],
      partitionKey: json['partitionKey'] != null
          ? CookiePartitionKeyOrString.fromJson(json['partitionKey'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['value'] = value;
    if (url != null) {
      map['url'] = url;
    }
    if (domain != null) {
      map['domain'] = domain;
    }
    if (path != null) {
      map['path'] = path;
    }
    if (secure != null) {
      map['secure'] = secure;
    }
    if (httpOnly != null) {
      map['httpOnly'] = httpOnly;
    }
    if (sameSite != null) {
      map['sameSite'] = sameSite;
    }
    if (expires != null) {
      map['expires'] = expires;
    }
    if (priority != null) {
      map['priority'] = priority;
    }
    if (sourceScheme != null) {
      map['sourceScheme'] = sourceScheme;
    }
    if (partitionKey != null) {
      map['partitionKey'] = partitionKey?.toJson();
    }
    return map;
  }
}

/// Represents a cookie partition key in Chrome.
class CookiePartitionKey {
  /// The site of the top-level URL the browser was visiting at the start of the request
  /// to the endpoint that set the cookie.
  ///
  /// In Chrome, maps to the CDP's `topLevelSite` partition key.
  final String sourceOrigin;

  /// Indicates if the cookie has any ancestors that are cross-site to
  /// the topLevelSite.
  ///
  /// Supported only in Chrome.
  final bool? hasCrossSiteAncestor;

  CookiePartitionKey({required this.sourceOrigin, this.hasCrossSiteAncestor});

  factory CookiePartitionKey.fromJson(Map<String, dynamic> json) {
    return CookiePartitionKey(
      sourceOrigin: json['sourceOrigin'],
      hasCrossSiteAncestor: json['hasCrossSiteAncestor'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['sourceOrigin'] = sourceOrigin;
    if (hasCrossSiteAncestor != null) {
      map['hasCrossSiteAncestor'] = hasCrossSiteAncestor;
    }
    return map;
  }
}

class GoToOptions {
  /// If provided, it will take preference over the referer header value set by
  /// [ Page.setExtraHTTPHeaderspage.setExtraHTTPHeaders()].
  final String? referer;

  /// If provided, it will take preference over the referer-policy header value
  /// set by [ Page.setExtraHTTPHeaderspage.setExtraHTTPHeaders()].
  final String? referrerPolicy;

  /// Maximum wait time in milliseconds. Pass 0 to disable the timeout.
  ///
  /// The default value can be changed by using the
  /// [ Page.setDefaultTimeout] or [ Page.setDefaultNavigationTimeout]
  /// methods.
  final num? timeout;

  /// When to consider waiting succeeds. Given an array of event strings, waiting
  /// is considered to be successful after all events have been fired.
  final ListStringOrString? waitUntil;

  /// A signal object that allows you to cancel the call.
  final AbortSignal? signal;

  GoToOptions({
    this.referer,
    this.referrerPolicy,
    this.timeout,
    this.waitUntil,
    this.signal,
  });

  factory GoToOptions.fromJson(Map<String, dynamic> json) {
    return GoToOptions(
      referer: json['referer'],
      referrerPolicy: json['referrerPolicy'],
      timeout: json['timeout'],
      waitUntil: json['waitUntil'] != null
          ? ListStringOrString.fromJson(json['waitUntil'])
          : null,
      signal: json['signal'] != null
          ? AbortSignal.fromJson(json['signal'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (referer != null) {
      map['referer'] = referer;
    }
    if (referrerPolicy != null) {
      map['referrerPolicy'] = referrerPolicy;
    }
    if (timeout != null) {
      map['timeout'] = timeout;
    }
    if (waitUntil != null) {
      map['waitUntil'] = waitUntil?.toJson();
    }
    if (signal != null) {
      map['signal'] = signal?.toJson();
    }
    return map;
  }
}

class AbortSignal {
  final bool aborted;
  final Map<String, dynamic> onabort;
  final Map<String, dynamic> reason;

  AbortSignal({
    required this.aborted,
    required this.onabort,
    required this.reason,
  });

  factory AbortSignal.fromJson(Map<String, dynamic> json) {
    return AbortSignal(
      aborted: json['aborted'],
      onabort: json['onabort'],
      reason: json['reason'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['aborted'] = aborted;
    map['onabort'] = onabort;
    map['reason'] = reason;
    return map;
  }
}

class Recordstringunknown {
  Recordstringunknown();

  factory Recordstringunknown.fromJson(Map<String, dynamic> json) {
    return Recordstringunknown();
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    return map;
  }
}

/// Used to specify User Agent Client Hints to emulate. See https://wicg.github.io/ua-client-hints
/// Missing optional values will be filled in by the target with what it would normally use.
class ProtocolEmulationUserAgentMetadata {
  /// Brands appearing in Sec-CH-UA.
  final List<ProtocolEmulationUserAgentBrandVersion>? brands;

  /// Brands appearing in Sec-CH-UA-Full-Version-List.
  final List<ProtocolEmulationUserAgentBrandVersion>? fullVersionList;
  final String? fullVersion;
  final String platform;
  final String platformVersion;
  final String architecture;
  final String model;
  final bool mobile;
  final String? bitness;
  final bool? wow64;

  /// Used to specify User Agent form-factor values.
  /// See https://wicg.github.io/ua-client-hints/#sec-ch-ua-form-factors
  final List<String>? formFactors;

  ProtocolEmulationUserAgentMetadata({
    this.brands,
    this.fullVersionList,
    this.fullVersion,
    required this.platform,
    required this.platformVersion,
    required this.architecture,
    required this.model,
    required this.mobile,
    this.bitness,
    this.wow64,
    this.formFactors,
  });

  factory ProtocolEmulationUserAgentMetadata.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProtocolEmulationUserAgentMetadata(
      brands: json['brands'] != null
          ? (json['brands'] as List)
                .map((i) => ProtocolEmulationUserAgentBrandVersion.fromJson(i))
                .toList()
          : null,
      fullVersionList: json['fullVersionList'] != null
          ? (json['fullVersionList'] as List)
                .map((i) => ProtocolEmulationUserAgentBrandVersion.fromJson(i))
                .toList()
          : null,
      fullVersion: json['fullVersion'],
      platform: json['platform'],
      platformVersion: json['platformVersion'],
      architecture: json['architecture'],
      model: json['model'],
      mobile: json['mobile'],
      bitness: json['bitness'],
      wow64: json['wow64'],
      formFactors: json['formFactors'] != null
          ? List<String>.from(json['formFactors'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (brands != null) {
      map['brands'] = brands?.map((i) => i.toJson()).toList();
    }
    if (fullVersionList != null) {
      map['fullVersionList'] = fullVersionList?.map((i) => i.toJson()).toList();
    }
    if (fullVersion != null) {
      map['fullVersion'] = fullVersion;
    }
    map['platform'] = platform;
    map['platformVersion'] = platformVersion;
    map['architecture'] = architecture;
    map['model'] = model;
    map['mobile'] = mobile;
    if (bitness != null) {
      map['bitness'] = bitness;
    }
    if (wow64 != null) {
      map['wow64'] = wow64;
    }
    if (formFactors != null) {
      map['formFactors'] = formFactors;
    }
    return map;
  }
}

/// Used to specify User Agent Client Hints to emulate. See https://wicg.github.io/ua-client-hints
class ProtocolEmulationUserAgentBrandVersion {
  final String brand;
  final String version;

  ProtocolEmulationUserAgentBrandVersion({
    required this.brand,
    required this.version,
  });

  factory ProtocolEmulationUserAgentBrandVersion.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProtocolEmulationUserAgentBrandVersion(
      brand: json['brand'],
      version: json['version'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['brand'] = brand;
    map['version'] = version;
    return map;
  }
}

class Viewport {
  /// The page width in CSS pixels.
  final num width;

  /// The page height in CSS pixels.
  final num height;

  /// Specify device scale factor.
  /// See [ https://developer.mozilla.org/en-US/docs/Web/API/Window/devicePixelRatio devicePixelRatio] for more info.
  final num? deviceScaleFactor;

  /// Whether the `meta viewport` tag is taken into account.
  final bool? isMobile;

  /// Specifies if the viewport is in landscape mode.
  final bool? isLandscape;

  /// Specify if the viewport supports touch events.
  final bool? hasTouch;

  Viewport({
    required this.width,
    required this.height,
    this.deviceScaleFactor,
    this.isMobile,
    this.isLandscape,
    this.hasTouch,
  });

  factory Viewport.fromJson(Map<String, dynamic> json) {
    return Viewport(
      width: json['width'],
      height: json['height'],
      deviceScaleFactor: json['deviceScaleFactor'],
      isMobile: json['isMobile'],
      isLandscape: json['isLandscape'],
      hasTouch: json['hasTouch'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['width'] = width;
    map['height'] = height;
    if (deviceScaleFactor != null) {
      map['deviceScaleFactor'] = deviceScaleFactor;
    }
    if (isMobile != null) {
      map['isMobile'] = isMobile;
    }
    if (isLandscape != null) {
      map['isLandscape'] = isLandscape;
    }
    if (hasTouch != null) {
      map['hasTouch'] = hasTouch;
    }
    return map;
  }
}

class CDPLaunchOptions {
  final List<String>? args;
  final Map<String, dynamic>? defaultViewport;
  final bool? devtools;
  final bool? dumpio;
  final Map<String, dynamic>? headless;
  final ListStringOrBool? ignoreDefaultArgs;
  final bool? ignoreHTTPSErrors;
  final bool? acceptInsecureCerts;
  final num? slowMo;
  final bool? stealth;
  final num? timeout;
  final String? userDataDir;
  final bool? waitForInitialPage;

  CDPLaunchOptions({
    this.args,
    this.defaultViewport,
    this.devtools,
    this.dumpio,
    this.headless,
    this.ignoreDefaultArgs,
    this.ignoreHTTPSErrors,
    this.acceptInsecureCerts,
    this.slowMo,
    this.stealth,
    this.timeout,
    this.userDataDir,
    this.waitForInitialPage,
  });

  factory CDPLaunchOptions.fromJson(Map<String, dynamic> json) {
    return CDPLaunchOptions(
      args: json['args'] != null ? List<String>.from(json['args']) : null,
      defaultViewport: json['defaultViewport'],
      devtools: json['devtools'],
      dumpio: json['dumpio'],
      headless: json['headless'],
      ignoreDefaultArgs: json['ignoreDefaultArgs'] != null
          ? ListStringOrBool.fromJson(json['ignoreDefaultArgs'])
          : null,
      ignoreHTTPSErrors: json['ignoreHTTPSErrors'],
      acceptInsecureCerts: json['acceptInsecureCerts'],
      slowMo: json['slowMo'],
      stealth: json['stealth'],
      timeout: json['timeout'],
      userDataDir: json['userDataDir'],
      waitForInitialPage: json['waitForInitialPage'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (args != null) {
      map['args'] = args;
    }
    if (defaultViewport != null) {
      map['defaultViewport'] = defaultViewport;
    }
    if (devtools != null) {
      map['devtools'] = devtools;
    }
    if (dumpio != null) {
      map['dumpio'] = dumpio;
    }
    if (headless != null) {
      map['headless'] = headless;
    }
    if (ignoreDefaultArgs != null) {
      map['ignoreDefaultArgs'] = ignoreDefaultArgs?.toJson();
    }
    if (ignoreHTTPSErrors != null) {
      map['ignoreHTTPSErrors'] = ignoreHTTPSErrors;
    }
    if (acceptInsecureCerts != null) {
      map['acceptInsecureCerts'] = acceptInsecureCerts;
    }
    if (slowMo != null) {
      map['slowMo'] = slowMo;
    }
    if (stealth != null) {
      map['stealth'] = stealth;
    }
    if (timeout != null) {
      map['timeout'] = timeout;
    }
    if (userDataDir != null) {
      map['userDataDir'] = userDataDir;
    }
    if (waitForInitialPage != null) {
      map['waitForInitialPage'] = waitForInitialPage;
    }
    return map;
  }
}

class BrowserServerOptions {
  final List<String>? args;
  final bool? chromiumSandbox;
  final bool? devtools;
  final String? downloadsPath;
  final bool? headless;
  final ListStringOrBool? ignoreDefaultArgs;
  final Map<String, dynamic>? proxy;
  final num? timeout;
  final String? tracesDir;

  BrowserServerOptions({
    this.args,
    this.chromiumSandbox,
    this.devtools,
    this.downloadsPath,
    this.headless,
    this.ignoreDefaultArgs,
    this.proxy,
    this.timeout,
    this.tracesDir,
  });

  factory BrowserServerOptions.fromJson(Map<String, dynamic> json) {
    return BrowserServerOptions(
      args: json['args'] != null ? List<String>.from(json['args']) : null,
      chromiumSandbox: json['chromiumSandbox'],
      devtools: json['devtools'],
      downloadsPath: json['downloadsPath'],
      headless: json['headless'],
      ignoreDefaultArgs: json['ignoreDefaultArgs'] != null
          ? ListStringOrBool.fromJson(json['ignoreDefaultArgs'])
          : null,
      proxy: json['proxy'],
      timeout: json['timeout'],
      tracesDir: json['tracesDir'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (args != null) {
      map['args'] = args;
    }
    if (chromiumSandbox != null) {
      map['chromiumSandbox'] = chromiumSandbox;
    }
    if (devtools != null) {
      map['devtools'] = devtools;
    }
    if (downloadsPath != null) {
      map['downloadsPath'] = downloadsPath;
    }
    if (headless != null) {
      map['headless'] = headless;
    }
    if (ignoreDefaultArgs != null) {
      map['ignoreDefaultArgs'] = ignoreDefaultArgs?.toJson();
    }
    if (proxy != null) {
      map['proxy'] = proxy;
    }
    if (timeout != null) {
      map['timeout'] = timeout;
    }
    if (tracesDir != null) {
      map['tracesDir'] = tracesDir;
    }
    return map;
  }
}

class JSONSchema {
  final String code;
  final Map<String, dynamic>? context;

  JSONSchema({required this.code, this.context});

  factory JSONSchema.fromJson(Map<String, dynamic> json) {
    return JSONSchema(code: json['code'], context: json['context']);
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    if (context != null) {
      map['context'] = context;
    }
    return map;
  }
}

class CDPJSONPayload {
  /// The description of the target. Generally the page's title.
  final String description;

  /// The fully-qualified URL of the Devtools inspector app.
  final String devtoolsFrontendUrl;

  /// A Unique Id for the underlying target.
  final String id;

  /// The title of the target. For pages this is the page's title.
  final String title;

  /// The type of target, generally "page" or "background_page".
  final String type;

  /// The current URL the target is consuming or visiting.
  final String url;

  /// The target or page's WebSocket Debugger URL. Primarily used for legacy
  /// libraries to connect and inspect or remote automate this target.
  final String webSocketDebuggerUrl;

  CDPJSONPayload({
    required this.description,
    required this.devtoolsFrontendUrl,
    required this.id,
    required this.title,
    required this.type,
    required this.url,
    required this.webSocketDebuggerUrl,
  });

  factory CDPJSONPayload.fromJson(Map<String, dynamic> json) {
    return CDPJSONPayload(
      description: json['description'],
      devtoolsFrontendUrl: json['devtoolsFrontendUrl'],
      id: json['id'],
      title: json['title'],
      type: json['type'],
      url: json['url'],
      webSocketDebuggerUrl: json['webSocketDebuggerUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['description'] = description;
    map['devtoolsFrontendUrl'] = devtoolsFrontendUrl;
    map['id'] = id;
    map['title'] = title;
    map['type'] = type;
    map['url'] = url;
    map['webSocketDebuggerUrl'] = webSocketDebuggerUrl;
    return map;
  }
}

class PDFMargin {
  final StringOrNum? top;
  final StringOrNum? bottom;
  final StringOrNum? left;
  final StringOrNum? right;

  PDFMargin({this.top, this.bottom, this.left, this.right});

  factory PDFMargin.fromJson(Map<String, dynamic> json) {
    return PDFMargin(
      top: json['top'] != null ? StringOrNum.fromJson(json['top']) : null,
      bottom: json['bottom'] != null
          ? StringOrNum.fromJson(json['bottom'])
          : null,
      left: json['left'] != null ? StringOrNum.fromJson(json['left']) : null,
      right: json['right'] != null ? StringOrNum.fromJson(json['right']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (top != null) {
      map['top'] = top?.toJson();
    }
    if (bottom != null) {
      map['bottom'] = bottom?.toJson();
    }
    if (left != null) {
      map['left'] = left?.toJson();
    }
    if (right != null) {
      map['right'] = right?.toJson();
    }
    return map;
  }
}

class ScrapeDebugOptions {
  final bool? console;
  final bool? cookies;
  final bool? html;
  final bool? network;
  final bool? screenshot;

  ScrapeDebugOptions({
    this.console,
    this.cookies,
    this.html,
    this.network,
    this.screenshot,
  });

  factory ScrapeDebugOptions.fromJson(Map<String, dynamic> json) {
    return ScrapeDebugOptions(
      console: json['console'],
      cookies: json['cookies'],
      html: json['html'],
      network: json['network'],
      screenshot: json['screenshot'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (console != null) {
      map['console'] = console;
    }
    if (cookies != null) {
      map['cookies'] = cookies;
    }
    if (html != null) {
      map['html'] = html;
    }
    if (network != null) {
      map['network'] = network;
    }
    if (screenshot != null) {
      map['screenshot'] = screenshot;
    }
    return map;
  }
}

class ScrapeElementSelector {
  final String selector;
  final num? timeout;

  ScrapeElementSelector({required this.selector, this.timeout});

  factory ScrapeElementSelector.fromJson(Map<String, dynamic> json) {
    return ScrapeElementSelector(
      selector: json['selector'],
      timeout: json['timeout'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['selector'] = selector;
    if (timeout != null) {
      map['timeout'] = timeout;
    }
    return map;
  }
}

/// Represents a cookie object.
class Cookie {
  /// Cookie path.
  final String path;

  /// Cookie expiration date as the number of seconds since the UNIX epoch. Set to `-1` for
  /// session cookies
  final num expires;

  /// Cookie size.
  final num size;

  /// True if cookie is secure.
  final bool secure;

  /// True in case of session cookie.
  final bool session;

  /// True if cookie partition key is opaque. Supported only in Chrome.
  final bool? partitionKeyOpaque;

  /// Cookie name.
  final String name;

  /// Cookie value.
  final String value;

  /// Cookie domain.
  final String domain;

  /// True if cookie is http-only.
  final bool? httpOnly;

  /// Cookie SameSite type.
  final String? sameSite;

  /// Cookie Priority. Supported only in Chrome.
  final String? priority;

  /// Cookie source scheme type. Supported only in Chrome.
  final String? sourceScheme;

  /// Cookie partition key. In Chrome, it matches the top-level site the
  /// partitioned cookie is available in. In Firefox, it matches the
  /// source origin in the
  /// [ https://w3c.github.io/webdriver-bidi/#type-storage-PartitionKey PartitionKey].
  final CookiePartitionKeyOrString? partitionKey;

  Cookie({
    required this.path,
    required this.expires,
    required this.size,
    required this.secure,
    required this.session,
    this.partitionKeyOpaque,
    required this.name,
    required this.value,
    required this.domain,
    this.httpOnly,
    this.sameSite,
    this.priority,
    this.sourceScheme,
    this.partitionKey,
  });

  factory Cookie.fromJson(Map<String, dynamic> json) {
    return Cookie(
      path: json['path'],
      expires: json['expires'],
      size: json['size'],
      secure: json['secure'],
      session: json['session'],
      partitionKeyOpaque: json['partitionKeyOpaque'],
      name: json['name'],
      value: json['value'],
      domain: json['domain'],
      httpOnly: json['httpOnly'],
      sameSite: json['sameSite'],
      priority: json['priority'],
      sourceScheme: json['sourceScheme'],
      partitionKey: json['partitionKey'] != null
          ? CookiePartitionKeyOrString.fromJson(json['partitionKey'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['path'] = path;
    map['expires'] = expires;
    map['size'] = size;
    map['secure'] = secure;
    map['session'] = session;
    if (partitionKeyOpaque != null) {
      map['partitionKeyOpaque'] = partitionKeyOpaque;
    }
    map['name'] = name;
    map['value'] = value;
    map['domain'] = domain;
    if (httpOnly != null) {
      map['httpOnly'] = httpOnly;
    }
    if (sameSite != null) {
      map['sameSite'] = sameSite;
    }
    if (priority != null) {
      map['priority'] = priority;
    }
    if (sourceScheme != null) {
      map['sourceScheme'] = sourceScheme;
    }
    if (partitionKey != null) {
      map['partitionKey'] = partitionKey?.toJson();
    }
    return map;
  }
}

class InBoundRequest {
  final Map<String, dynamic> headers;
  final num status;
  final String url;

  InBoundRequest({
    required this.headers,
    required this.status,
    required this.url,
  });

  factory InBoundRequest.fromJson(Map<String, dynamic> json) {
    return InBoundRequest(
      headers: json['headers'],
      status: json['status'],
      url: json['url'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['headers'] = headers;
    map['status'] = status;
    map['url'] = url;
    return map;
  }
}

class OutBoundRequest {
  final Map<String, dynamic> headers;
  final String method;
  final String url;

  OutBoundRequest({
    required this.headers,
    required this.method,
    required this.url,
  });

  factory OutBoundRequest.fromJson(Map<String, dynamic> json) {
    return OutBoundRequest(
      headers: json['headers'],
      method: json['method'],
      url: json['url'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['headers'] = headers;
    map['method'] = method;
    map['url'] = url;
    return map;
  }
}

class ScreenshotOptions {
  final bool? optimizeForSpeed;
  final String? type;

  /// Quality of the image, between 0-100. Not applicable to `png` images.
  final num? quality;

  /// Capture the screenshot from the surface, rather than the view.
  final bool? fromSurface;

  /// When `true`, takes a screenshot of the full page.
  final bool? fullPage;

  /// Hides default white background and allows capturing screenshots with transparency.
  final bool? omitBackground;

  /// The file path to save the image to. The screenshot type will be inferred
  /// from file extension. If path is a relative path, then it is resolved
  /// relative to current working directory. If no path is provided, the image
  /// won't be saved to the disk.
  final String? path;

  /// Specifies the region of the page/element to clip.
  final ScreenshotClip? clip;

  /// Encoding of the image.
  final String? encoding;

  /// Capture the screenshot beyond the viewport.
  final bool? captureBeyondViewport;

  ScreenshotOptions({
    this.optimizeForSpeed,
    this.type,
    this.quality,
    this.fromSurface,
    this.fullPage,
    this.omitBackground,
    this.path,
    this.clip,
    this.encoding,
    this.captureBeyondViewport,
  });

  factory ScreenshotOptions.fromJson(Map<String, dynamic> json) {
    return ScreenshotOptions(
      optimizeForSpeed: json['optimizeForSpeed'],
      type: json['type'],
      quality: json['quality'],
      fromSurface: json['fromSurface'],
      fullPage: json['fullPage'],
      omitBackground: json['omitBackground'],
      path: json['path'],
      clip: json['clip'] != null ? ScreenshotClip.fromJson(json['clip']) : null,
      encoding: json['encoding'],
      captureBeyondViewport: json['captureBeyondViewport'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (optimizeForSpeed != null) {
      map['optimizeForSpeed'] = optimizeForSpeed;
    }
    if (type != null) {
      map['type'] = type;
    }
    if (quality != null) {
      map['quality'] = quality;
    }
    if (fromSurface != null) {
      map['fromSurface'] = fromSurface;
    }
    if (fullPage != null) {
      map['fullPage'] = fullPage;
    }
    if (omitBackground != null) {
      map['omitBackground'] = omitBackground;
    }
    if (path != null) {
      map['path'] = path;
    }
    if (clip != null) {
      map['clip'] = clip?.toJson();
    }
    if (encoding != null) {
      map['encoding'] = encoding;
    }
    if (captureBeyondViewport != null) {
      map['captureBeyondViewport'] = captureBeyondViewport;
    }
    return map;
  }
}

class ScreenshotClip {
  final num? scale;

  /// the width of the element in pixels.
  final num width;

  /// the height of the element in pixels.
  final num height;
  final num x;
  final num y;

  ScreenshotClip({
    this.scale,
    required this.width,
    required this.height,
    required this.x,
    required this.y,
  });

  factory ScreenshotClip.fromJson(Map<String, dynamic> json) {
    return ScreenshotClip(
      scale: json['scale'],
      width: json['width'],
      height: json['height'],
      x: json['x'],
      y: json['y'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (scale != null) {
      map['scale'] = scale;
    }
    map['width'] = width;
    map['height'] = height;
    map['x'] = x;
    map['y'] = y;
    return map;
  }
}

class IBrowserlessStats {
  final num cpu;
  final num date;
  final num error;
  final num maxConcurrent;
  final num maxTime;
  final num meanTime;
  final num memory;
  final num minTime;
  final num queued;
  final num rejected;
  final List<num> sessionTimes;
  final num successful;
  final num timedout;
  final num totalTime;
  final num unauthorized;
  final num unhealthy;
  final num units;

  IBrowserlessStats({
    required this.cpu,
    required this.date,
    required this.error,
    required this.maxConcurrent,
    required this.maxTime,
    required this.meanTime,
    required this.memory,
    required this.minTime,
    required this.queued,
    required this.rejected,
    required this.sessionTimes,
    required this.successful,
    required this.timedout,
    required this.totalTime,
    required this.unauthorized,
    required this.unhealthy,
    required this.units,
  });

  factory IBrowserlessStats.fromJson(Map<String, dynamic> json) {
    return IBrowserlessStats(
      cpu: json['cpu'],
      date: json['date'],
      error: json['error'],
      maxConcurrent: json['maxConcurrent'],
      maxTime: json['maxTime'],
      meanTime: json['meanTime'],
      memory: json['memory'],
      minTime: json['minTime'],
      queued: json['queued'],
      rejected: json['rejected'],
      sessionTimes: List<num>.from(json['sessionTimes']),
      successful: json['successful'],
      timedout: json['timedout'],
      totalTime: json['totalTime'],
      unauthorized: json['unauthorized'],
      unhealthy: json['unhealthy'],
      units: json['units'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['cpu'] = cpu;
    map['date'] = date;
    map['error'] = error;
    map['maxConcurrent'] = maxConcurrent;
    map['maxTime'] = maxTime;
    map['meanTime'] = meanTime;
    map['memory'] = memory;
    map['minTime'] = minTime;
    map['queued'] = queued;
    map['rejected'] = rejected;
    map['sessionTimes'] = sessionTimes;
    map['successful'] = successful;
    map['timedout'] = timedout;
    map['totalTime'] = totalTime;
    map['unauthorized'] = unauthorized;
    map['unhealthy'] = unhealthy;
    map['units'] = units;
    return map;
  }
}

class BrowserlessSessionJSON {
  final String browser;
  final String browserId;
  final String id;
  final String initialConnectURL;
  final String killURL;
  final BrowserServerOptionsOrCDPLaunchOptions launchOptions;
  final num numbConnected;
  final ListStringOrString routePath;
  final num startedOn;
  final num timeAliveMs;
  final String? trackingId;
  final String userDataDir;

  BrowserlessSessionJSON({
    required this.browser,
    required this.browserId,
    required this.id,
    required this.initialConnectURL,
    required this.killURL,
    required this.launchOptions,
    required this.numbConnected,
    required this.routePath,
    required this.startedOn,
    required this.timeAliveMs,
    this.trackingId,
    required this.userDataDir,
  });

  factory BrowserlessSessionJSON.fromJson(Map<String, dynamic> json) {
    return BrowserlessSessionJSON(
      browser: json['browser'],
      browserId: json['browserId'],
      id: json['id'],
      initialConnectURL: json['initialConnectURL'],
      killURL: json['killURL'],
      launchOptions: BrowserServerOptionsOrCDPLaunchOptions.fromJson(
        json['launchOptions'],
      ),
      numbConnected: json['numbConnected'],
      routePath: ListStringOrString.fromJson(json['routePath']),
      startedOn: json['startedOn'],
      timeAliveMs: json['timeAliveMs'],
      trackingId: json['trackingId'],
      userDataDir: json['userDataDir'],
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['browser'] = browser;
    map['browserId'] = browserId;
    map['id'] = id;
    map['initialConnectURL'] = initialConnectURL;
    map['killURL'] = killURL;
    map['launchOptions'] = launchOptions.toJson();
    map['numbConnected'] = numbConnected;
    map['routePath'] = routePath.toJson();
    map['startedOn'] = startedOn;
    map['timeAliveMs'] = timeAliveMs;
    if (trackingId != null) {
      map['trackingId'] = trackingId;
    }
    map['userDataDir'] = userDataDir;
    return map;
  }
}

class BrowserlessChromiumHttpApi {
  final String baseUrl;
  final String? defaultToken;
  final http.Client _client;
  BrowserlessChromiumHttpApi({
    required this.baseUrl,
    this.defaultToken,
    required this._client,
  });

  /// HTTP Method: POST
  /// A JSON-based API. Given a "url" or "html" field, runs and returns HTML content after the page has loaded and JavaScript has parsed.
  ///
  /// **Note:** This endpoint is also available at: `/content` for backwards compatibility.
  /// Summary: /chromium/content
  Future<String> content({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    Map<String, dynamic>? body,
  }) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/chromium/content';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('POST', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return '';
    return response.body;
  }

  /// HTTP Method: POST
  /// A JSON or JavaScript content-type API for returning files Chrome has downloaded during
  /// the execution of puppeteer code, which is ran inside context of the browser.
  /// Browserless sets up a blank page, a fresh download directory, injects your puppeteer code, and then executes it.
  /// You can load external libraries via the "import" syntax, and import ESM-style modules
  /// that are written for execution inside of the browser. Once your script is finished, any
  /// downloaded files from Chromium are returned back with the appropriate content-type header.
  ///
  /// **Note:** This endpoint is also available at: `/download` for backwards compatibility.
  /// Summary: /chromium/download
  Future<String> download({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    JSONSchema? body,
  }) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/chromium/download';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('POST', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body.toJson());
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return '';
    return response.body;
  }

  /// HTTP Method: POST
  /// A JSON or JavaScript content-type API for running puppeteer code in the browser's context.
  /// Browserless sets up a blank page, injects your puppeteer code, and runs it.
  /// You can optionally load external libraries via the "import" module that are meant for browser usage.
  /// Values returned from the function are checked and an appropriate content-type and response is sent back
  /// to your HTTP call.
  ///
  /// **Note:** This endpoint is also available at: `/function` for backwards compatibility.
  /// Summary: /chromium/function
  Future<String> function({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    JSONSchema? body,
  }) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/chromium/function';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('POST', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body.toJson());
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return '';
    return response.body;
  }

  /// HTTP Method: POST
  /// A JSON-based API for getting a PDF binary from either a supplied
  /// "url" or "html" payload in your request. Many options exist for
  /// injecting cookies, request interceptors, user-agents and waiting for
  /// selectors, timers and more.
  ///
  /// **Note:** This endpoint is also available at: `/pdf` for backwards compatibility.
  /// Summary: /chromium/pdf
  Future<Uint8List> pdf({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    Map<String, dynamic>? body,
  }) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/chromium/pdf';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('POST', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return Uint8List(0);
    return response.bodyBytes;
  }

  /// HTTP Method: POST
  /// Run lighthouse performance audits with a supplied "url" in your JSON payload.
  ///
  /// **Note:** This endpoint is also available at: `/performance` for backwards compatibility.
  /// Summary: /chromium/performance
  Future<Map<String, dynamic>> performance({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    Map<String, dynamic>? body,
  }) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/chromium/performance';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('POST', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return {};
    return jsonDecode(response.body);
  }

  /// HTTP Method: POST
  /// A JSON-based API that returns text, html, and meta-data from a given list of selectors.
  /// Debugging information is available by sending in the appropriate flags in the "debugOpts"
  /// property. Responds with an array of JSON objects.
  ///
  /// **Note:** This endpoint is also available at: `/scrape` for backwards compatibility.
  /// Summary: /chromium/scrape
  Future<Map<String, dynamic>> scrape({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    Map<String, dynamic>? body,
  }) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/chromium/scrape';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('POST', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return {};
    return jsonDecode(response.body);
  }

  /// HTTP Method: POST
  /// A JSON-based API for getting a screenshot binary from either a supplied
  /// "url" or "html" payload in your request. Many options exist including
  /// cookies, user-agents, setting timers and network mocks.
  ///
  /// **Note:** This endpoint is also available at: `/screenshot` for backwards compatibility.
  /// Summary: /chromium/screenshot
  Future<Uint8List> screenshot({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    Map<String, dynamic>? body,
  }) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/chromium/screenshot';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('POST', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return Uint8List(0);
    return response.bodyBytes;
  }
}

class BrowserlessJsonHttpApi {
  final String baseUrl;
  final String? defaultToken;
  final http.Client _client;
  BrowserlessJsonHttpApi({
    required this.baseUrl,
    this.defaultToken,
    required this._client,
  });

  /// HTTP Method: GET
  /// Returns a JSON payload that acts as a pass-through to the DevTools /json/list HTTP API in Chromium and Chrome.
  /// Browserless crafts this payload so that remote clients can connect to the underlying "webSocketDebuggerUrl"
  /// properly, excluding any API tokens in that URL. If under authentication be sure to include your authorization.
  /// Summary: /json/list
  Future<List<CDPJSONPayload>> list({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/json/list';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return [];
    return (jsonDecode(response.body) as List)
        .map((i) => CDPJSONPayload.fromJson(i))
        .toList();
  }

  /// HTTP Method: PUT
  /// Returns a JSON payload that acts as a pass-through to the DevTools /json/new HTTP API in Chromium.
  /// Browserless mocks this payload so that remote clients can connect to the underlying "webSocketDebuggerUrl"
  /// which will cause Browserless to start the browser and proxy that request into a blank page.
  /// Summary: /json/new
  Future<Map<String, dynamic>> create({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/json/new';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('PUT', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return {};
    return jsonDecode(response.body);
  }

  /// HTTP Method: GET
  /// Returns Protocol JSON meta-data that Chrome and Chromium come with.
  /// Summary: /json/protocol
  Future<Map<String, dynamic>> protocol({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/json/protocol';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return {};
    return jsonDecode(response.body);
  }

  /// HTTP Method: GET
  /// Returns a JSON payload that acts as a pass-through to the DevTools /json/version protocol in Chrome and Chromium.
  /// Summary: /json/version
  Future<Map<String, dynamic>> version({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/json/version';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return {};
    return jsonDecode(response.body);
  }
}

class BrowserlessMetricsHttpApi {
  final String baseUrl;
  final String? defaultToken;
  final http.Client _client;
  BrowserlessMetricsHttpApi({
    required this.baseUrl,
    this.defaultToken,
    required this._client,
  });

  /// HTTP Method: GET
  /// Gets total metric details summed from the time the server started.
  /// Summary: /metrics/total
  Future<Map<String, dynamic>> total({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/metrics/total';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return {};
    return jsonDecode(response.body);
  }

  /// HTTP Method: GET
  /// Returns a list of metric details as far back as possible.
  /// Summary: /metrics
  Future<List<IBrowserlessStats>> call({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/metrics';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return [];
    return (jsonDecode(response.body) as List)
        .map((i) => IBrowserlessStats.fromJson(i))
        .toList();
  }
}

class BrowserlessDevtoolsWebSocketApi {
  final String baseUrl;
  final String? defaultToken;
  BrowserlessDevtoolsWebSocketApi({required this.baseUrl, this.defaultToken});

  /// Protocol: WebSocket
  /// Connect to an already-running Chromium process with a library like
  /// puppeteer, or others, that work over chrome-devtools-protocol. Chromium
  /// must already be launched in order to not return a 404.
  /// Summary: /devtools/browser/*
  WebSocketChannel browser({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    dynamic body,
  }) {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/devtools/browser/*';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final wsUri = uri.replace(scheme: uri.scheme == 'https' ? 'wss' : 'ws');
    return WebSocketChannel.connect(wsUri);
  }

  /// Protocol: WebSocket
  /// Connect to an existing page in Chromium with a library like
  /// chrome-remote-interface or others that work the page websocketDebugger
  /// URL. You can get this unique URL by calling the /json/list API
  /// or by finding the page's unique ID from your library of choice.
  /// Summary: /devtools/page/*
  WebSocketChannel page({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    dynamic body,
  }) {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/devtools/page/*';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final wsUri = uri.replace(scheme: uri.scheme == 'https' ? 'wss' : 'ws');
    return WebSocketChannel.connect(wsUri);
  }
}

class BrowserlessChromiumWebSocketApi {
  final String baseUrl;
  final String? defaultToken;
  BrowserlessChromiumWebSocketApi({required this.baseUrl, this.defaultToken});

  /// Protocol: WebSocket
  /// Launch and connect to Chromium with a library like puppeteer or others that work over chrome-devtools-protocol.
  ///
  /// **Note:** This endpoint is also available at: `/` for backwards compatibility.
  /// Summary: /chromium
  WebSocketChannel call({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    dynamic body,
  }) {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/chromium';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final wsUri = uri.replace(scheme: uri.scheme == 'https' ? 'wss' : 'ws');
    return WebSocketChannel.connect(wsUri);
  }

  /// Protocol: WebSocket
  /// Connect to Chromium with any playwright style library.
  ///
  /// **Note:** This endpoint is also available at: `/playwright/chromium` for backwards compatibility.
  /// Summary: /chromium/playwright
  WebSocketChannel playwright({
    bool? blockAds,
    BrowserServerOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    dynamic body,
  }) {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/chromium/playwright';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final wsUri = uri.replace(scheme: uri.scheme == 'https' ? 'wss' : 'ws');
    return WebSocketChannel.connect(wsUri);
  }
}

class BrowserlessFunctionWebSocketApi {
  final String baseUrl;
  final String? defaultToken;
  BrowserlessFunctionWebSocketApi({required this.baseUrl, this.defaultToken});

  /// Protocol: WebSocket
  /// Internally used by the POST /function API to connect the underlying client-side code to. Not intended for direct use but documented for completeness and to distinguish between other reconnect style calls.
  /// Summary: /function/connect/*
  WebSocketChannel connect({
    bool? blockAds,
    CDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    dynamic body,
  }) {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/function/connect/*';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final wsUri = uri.replace(scheme: uri.scheme == 'https' ? 'wss' : 'ws');
    return WebSocketChannel.connect(wsUri);
  }
}

/// REST API Client for Browserless v2.55.0
class BrowserlessHttpApi {
  final String baseUrl;
  final String? defaultToken;
  final http.Client _client = http.Client();

  late final BrowserlessChromiumHttpApi chromium = BrowserlessChromiumHttpApi(
    baseUrl: baseUrl,
    defaultToken: defaultToken,
    client: _client,
  );
  late final BrowserlessJsonHttpApi json = BrowserlessJsonHttpApi(
    baseUrl: baseUrl,
    defaultToken: defaultToken,
    client: _client,
  );
  late final BrowserlessMetricsHttpApi metrics = BrowserlessMetricsHttpApi(
    baseUrl: baseUrl,
    defaultToken: defaultToken,
    client: _client,
  );

  BrowserlessHttpApi({required this.baseUrl, this.defaultToken});

  /// HTTP Method: GET
  /// Returns a simple "204" HTTP code, with no response, indicating that the service itself is up and running.
  /// Useful for liveliness probes or other external checks.
  /// Summary: /active
  Future<String> active({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/active';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return '';
    return response.body;
  }

  /// HTTP Method: GET
  /// Returns a JSON payload of the current system configuration.
  /// Summary: /config
  Future<Map<String, dynamic>> config({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/config';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return {};
    return jsonDecode(response.body);
  }

  /// HTTP Method: GET
  /// Kill running sessions based on BrowserId or TrackingId.
  /// Summary: /kill/+([0-9a-zA-Z-_])
  Future<String> kill({
    bool? blockAds,
    String? browserId,
    BrowserServerOptionsOrCDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    dynamic body,
  }) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (browserId != null) {
      queryParams['browserId'] = browserId.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/kill/+([0-9a-zA-Z-_])';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return '';
    return jsonDecode(response.body);
  }

  /// HTTP Method: GET
  /// Returns a JSON payload of the current system versions, including the core API version.
  /// Summary: /meta
  Future<Map<String, dynamic>> meta({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/meta';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return {};
    return jsonDecode(response.body);
  }

  /// HTTP Method: GET
  /// Returns a JSON body of stats related to the pressure being exerted on the instance. This route is dynamic based upon the supplied "Accept" header, and will either return a human-readable message if the "Accept" header is set to "text/plain", or the default JSON body and a 200 HTTP code.
  ///
  /// When Accept is set to "text/plain" a human-readable message is sent back describing the state of the container, and either a "200" code (indicating "ok") or a "503" code (indicating that the service is unavailable due to load).
  ///
  /// If the "Accept" header is set to anything else it will return a JSON body with the same information.
  /// Summary: /pressure
  Future<Map<String, dynamic>> pressure({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/pressure';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return {};
    return jsonDecode(response.body);
  }

  /// HTTP Method: GET
  /// Lists all currently running sessions and relevant meta-data excluding potentially open pages.
  /// Summary: /sessions
  Future<List<BrowserlessSessionJSON>> sessions({
    bool? blockAds,
    BrowserServerOptionsOrCDPLaunchOptionsOrString? launch,
    String? profile,
    num? timeout,
    String? token,
    String? trackingId,
    dynamic body,
  }) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    if (blockAds != null) {
      queryParams['blockAds'] = blockAds.toString();
    }
    if (launch != null) {
      queryParams['launch'] = launch.toString();
    }
    if (profile != null) {
      queryParams['profile'] = profile.toString();
    }
    if (timeout != null) {
      queryParams['timeout'] = timeout.toString();
    }
    if (token != null) {
      queryParams['token'] = token.toString();
    }
    if (trackingId != null) {
      queryParams['trackingId'] = trackingId.toString();
    }
    final pathUrl = '/sessions';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return [];
    return (jsonDecode(response.body) as List)
        .map((i) => BrowserlessSessionJSON.fromJson(i))
        .toList();
  }

  /// HTTP Method: GET
  /// Serves static files inside of this "static" directory. Content-types will vary depending on the type =of file being returned.
  /// Summary: /
  Future<String> call({dynamic body}) async {
    final queryParams = <String, String>{};
    if (defaultToken != null) {
      queryParams['token'] = defaultToken!;
    }
    final pathUrl = '/';
    final uri = Uri.parse(
      '$baseUrl$pathUrl',
    ).replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
    final request = http.Request('GET', uri);
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final streamedResponse = await _client.send(request);
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.statusCode == 204) return '';
    return response.body;
  }
}

/// WebSocket API Client for Browserless v2.55.0
class BrowserlessWebSocketApi {
  final String baseUrl;
  final String? defaultToken;

  late final BrowserlessDevtoolsWebSocketApi devtools =
      BrowserlessDevtoolsWebSocketApi(
        baseUrl: baseUrl,
        defaultToken: defaultToken,
      );
  late final BrowserlessChromiumWebSocketApi chromium =
      BrowserlessChromiumWebSocketApi(
        baseUrl: baseUrl,
        defaultToken: defaultToken,
      );
  late final BrowserlessFunctionWebSocketApi function =
      BrowserlessFunctionWebSocketApi(
        baseUrl: baseUrl,
        defaultToken: defaultToken,
      );

  BrowserlessWebSocketApi({required this.baseUrl, this.defaultToken});
}

class CookiePartitionKeyOrString {
  final CookiePartitionKey? asCookiePartitionKey;
  final String? asString;

  CookiePartitionKeyOrString.fromCookiePartitionKey(this.asCookiePartitionKey)
    : asString = null;
  CookiePartitionKeyOrString.fromString(this.asString)
    : asCookiePartitionKey = null;

  dynamic toJson() {
    if (asCookiePartitionKey != null) return asCookiePartitionKey!.toJson();
    if (asString != null) return asString;
    return null;
  }

  @override
  String toString() {
    final val = toJson();
    if (val is String) return val;
    return jsonEncode(val);
  }

  factory CookiePartitionKeyOrString.fromJson(dynamic json) {
    if (json == null) {
      throw Exception('Cannot parse null as CookiePartitionKeyOrString');
    }
    if (json is Map<String, dynamic>) {
      try {
        return CookiePartitionKeyOrString.fromCookiePartitionKey(
          CookiePartitionKey.fromJson(json),
        );
      } catch (_) {}
    }
    if (json is String) return CookiePartitionKeyOrString.fromString(json);
    throw Exception(
      'Invalid type for CookiePartitionKeyOrString: ${json.runtimeType}',
    );
  }
}

class ListStringOrString {
  final List<String>? asListString;
  final String? asString;

  ListStringOrString.fromListString(this.asListString) : asString = null;
  ListStringOrString.fromString(this.asString) : asListString = null;

  dynamic toJson() {
    if (asListString != null) return asListString;
    if (asString != null) return asString;
    return null;
  }

  @override
  String toString() {
    final val = toJson();
    if (val is String) return val;
    return jsonEncode(val);
  }

  factory ListStringOrString.fromJson(dynamic json) {
    if (json == null) {
      throw Exception('Cannot parse null as ListStringOrString');
    }
    if (json is List) {
      return ListStringOrString.fromListString(List<String>.from(json));
    }
    if (json is String) return ListStringOrString.fromString(json);
    throw Exception('Invalid type for ListStringOrString: ${json.runtimeType}');
  }
}

class ListStringOrBool {
  final List<String>? asListString;
  final bool? asBool;

  ListStringOrBool.fromListString(this.asListString) : asBool = null;
  ListStringOrBool.fromBool(this.asBool) : asListString = null;

  dynamic toJson() {
    if (asListString != null) return asListString;
    if (asBool != null) return asBool;
    return null;
  }

  @override
  String toString() {
    final val = toJson();
    if (val is String) return val;
    return jsonEncode(val);
  }

  factory ListStringOrBool.fromJson(dynamic json) {
    if (json == null) throw Exception('Cannot parse null as ListStringOrBool');
    if (json is List) {
      return ListStringOrBool.fromListString(List<String>.from(json));
    }
    if (json is bool) return ListStringOrBool.fromBool(json);
    throw Exception('Invalid type for ListStringOrBool: ${json.runtimeType}');
  }
}

class StringOrNum {
  final String? asString;
  final num? asNum;

  StringOrNum.fromString(this.asString) : asNum = null;
  StringOrNum.fromNum(this.asNum) : asString = null;

  dynamic toJson() {
    if (asString != null) return asString;
    if (asNum != null) return asNum;
    return null;
  }

  @override
  String toString() {
    final val = toJson();
    if (val is String) return val;
    return jsonEncode(val);
  }

  factory StringOrNum.fromJson(dynamic json) {
    if (json == null) throw Exception('Cannot parse null as StringOrNum');
    if (json is String) return StringOrNum.fromString(json);
    if (json is num) return StringOrNum.fromNum(json);
    throw Exception('Invalid type for StringOrNum: ${json.runtimeType}');
  }
}

class BrowserServerOptionsOrCDPLaunchOptions {
  final BrowserServerOptions? asBrowserServerOptions;
  final CDPLaunchOptions? asCDPLaunchOptions;

  BrowserServerOptionsOrCDPLaunchOptions.fromBrowserServerOptions(
    this.asBrowserServerOptions,
  ) : asCDPLaunchOptions = null;
  BrowserServerOptionsOrCDPLaunchOptions.fromCDPLaunchOptions(
    this.asCDPLaunchOptions,
  ) : asBrowserServerOptions = null;

  dynamic toJson() {
    if (asBrowserServerOptions != null) return asBrowserServerOptions!.toJson();
    if (asCDPLaunchOptions != null) return asCDPLaunchOptions!.toJson();
    return null;
  }

  @override
  String toString() {
    final val = toJson();
    if (val is String) return val;
    return jsonEncode(val);
  }

  factory BrowserServerOptionsOrCDPLaunchOptions.fromJson(dynamic json) {
    if (json == null) {
      throw Exception(
        'Cannot parse null as BrowserServerOptionsOrCDPLaunchOptions',
      );
    }
    if (json is Map<String, dynamic>) {
      try {
        return BrowserServerOptionsOrCDPLaunchOptions.fromBrowserServerOptions(
          BrowserServerOptions.fromJson(json),
        );
      } catch (_) {}
    }
    if (json is Map<String, dynamic>) {
      try {
        return BrowserServerOptionsOrCDPLaunchOptions.fromCDPLaunchOptions(
          CDPLaunchOptions.fromJson(json),
        );
      } catch (_) {}
    }
    throw Exception(
      'Invalid type for BrowserServerOptionsOrCDPLaunchOptions: ${json.runtimeType}',
    );
  }
}

class CDPLaunchOptionsOrString {
  final CDPLaunchOptions? asCDPLaunchOptions;
  final String? asString;

  CDPLaunchOptionsOrString.fromCDPLaunchOptions(this.asCDPLaunchOptions)
    : asString = null;
  CDPLaunchOptionsOrString.fromString(this.asString)
    : asCDPLaunchOptions = null;

  dynamic toJson() {
    if (asCDPLaunchOptions != null) return asCDPLaunchOptions!.toJson();
    if (asString != null) return asString;
    return null;
  }

  @override
  String toString() {
    final val = toJson();
    if (val is String) return val;
    return jsonEncode(val);
  }

  factory CDPLaunchOptionsOrString.fromJson(dynamic json) {
    if (json == null) {
      throw Exception('Cannot parse null as CDPLaunchOptionsOrString');
    }
    if (json is Map<String, dynamic>) {
      try {
        return CDPLaunchOptionsOrString.fromCDPLaunchOptions(
          CDPLaunchOptions.fromJson(json),
        );
      } catch (_) {}
    }
    if (json is String) return CDPLaunchOptionsOrString.fromString(json);
    throw Exception(
      'Invalid type for CDPLaunchOptionsOrString: ${json.runtimeType}',
    );
  }
}

class BrowserServerOptionsOrString {
  final BrowserServerOptions? asBrowserServerOptions;
  final String? asString;

  BrowserServerOptionsOrString.fromBrowserServerOptions(
    this.asBrowserServerOptions,
  ) : asString = null;
  BrowserServerOptionsOrString.fromString(this.asString)
    : asBrowserServerOptions = null;

  dynamic toJson() {
    if (asBrowserServerOptions != null) return asBrowserServerOptions!.toJson();
    if (asString != null) return asString;
    return null;
  }

  @override
  String toString() {
    final val = toJson();
    if (val is String) return val;
    return jsonEncode(val);
  }

  factory BrowserServerOptionsOrString.fromJson(dynamic json) {
    if (json == null) {
      throw Exception('Cannot parse null as BrowserServerOptionsOrString');
    }
    if (json is Map<String, dynamic>) {
      try {
        return BrowserServerOptionsOrString.fromBrowserServerOptions(
          BrowserServerOptions.fromJson(json),
        );
      } catch (_) {}
    }
    if (json is String) return BrowserServerOptionsOrString.fromString(json);
    throw Exception(
      'Invalid type for BrowserServerOptionsOrString: ${json.runtimeType}',
    );
  }
}

class BrowserServerOptionsOrCDPLaunchOptionsOrString {
  final BrowserServerOptions? asBrowserServerOptions;
  final CDPLaunchOptions? asCDPLaunchOptions;
  final String? asString;

  BrowserServerOptionsOrCDPLaunchOptionsOrString.fromBrowserServerOptions(
    this.asBrowserServerOptions,
  ) : asCDPLaunchOptions = null,
      asString = null;
  BrowserServerOptionsOrCDPLaunchOptionsOrString.fromCDPLaunchOptions(
    this.asCDPLaunchOptions,
  ) : asBrowserServerOptions = null,
      asString = null;
  BrowserServerOptionsOrCDPLaunchOptionsOrString.fromString(this.asString)
    : asBrowserServerOptions = null,
      asCDPLaunchOptions = null;

  dynamic toJson() {
    if (asBrowserServerOptions != null) return asBrowserServerOptions!.toJson();
    if (asCDPLaunchOptions != null) return asCDPLaunchOptions!.toJson();
    if (asString != null) return asString;
    return null;
  }

  @override
  String toString() {
    final val = toJson();
    if (val is String) return val;
    return jsonEncode(val);
  }

  factory BrowserServerOptionsOrCDPLaunchOptionsOrString.fromJson(
    dynamic json,
  ) {
    if (json == null) {
      throw Exception(
        'Cannot parse null as BrowserServerOptionsOrCDPLaunchOptionsOrString',
      );
    }
    if (json is Map<String, dynamic>) {
      try {
        return BrowserServerOptionsOrCDPLaunchOptionsOrString.fromBrowserServerOptions(
          BrowserServerOptions.fromJson(json),
        );
      } catch (_) {}
    }
    if (json is Map<String, dynamic>) {
      try {
        return BrowserServerOptionsOrCDPLaunchOptionsOrString.fromCDPLaunchOptions(
          CDPLaunchOptions.fromJson(json),
        );
      } catch (_) {}
    }
    if (json is String) {
      return BrowserServerOptionsOrCDPLaunchOptionsOrString.fromString(json);
    }
    throw Exception(
      'Invalid type for BrowserServerOptionsOrCDPLaunchOptionsOrString: ${json.runtimeType}',
    );
  }
}
