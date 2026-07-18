# browserless

A fully-typed Dart SDK for interacting with [Browserless](https://www.browserless.io/).

This SDK is generated automatically directly from the Browserless OpenAPI (`swagger.json`) specifications, ensuring that all API endpoints, parameters, and Data Transfer Objects (DTOs) are typed and up to date.

## Features

- **Distinct API Clients**: Separates stateful connections from stateless requests:
  - `BrowserlessHttpApi`: For REST/HTTP endpoints (e.g., `/content`, `/pdf`, `/screenshot`).
  - `BrowserlessWebSocketApi`: For WebSocket connections (e.g., `/chromium`).
- **Fully Typed DTOs**: Includes classes like `CDPLaunchOptions`, `Viewport`, `ScreenshotOptions`, etc.
- **Dynamic Generator**: The included generator script authenticates and pulls the live `swagger.json` directly from your Browserless endpoint to generate the SDK.

## Getting Started

Add the package to your `pubspec.yaml` (or install via `dart pub add browserless`), then import the SDK:

```dart
import 'package:browserless/browserless_api.dart';
```

### Note for Contributors and Testing ⚠️
The `.env` file is **not pushed to version control** for security reasons.
If you want to run the tests (`dart test`) or regenerate the SDK (`dart run generator/generator.dart`), you **must** provide the `BROWSERLESS_ENDPOINT` and `BROWSERLESS_TOKEN` via a `.env` file in the root of the project, or directly through your system environment variables (useful for CI):

```env
BROWSERLESS_ENDPOINT=https://your-browserless-endpoint.com
BROWSERLESS_TOKEN=your-browserless-token
```

## Usage

### Using the REST API

```dart
import 'package:browserless/browserless_api.dart';

void main() async {
  final api = BrowserlessHttpApi(
    baseUrl: 'https://your-browserless-endpoint.com',
    defaultToken: 'your-browserless-token'
  );

  // Example: Getting active sessions
  final sessionsResponse = await api.json_list();
  print(sessionsResponse.body);

  // Example: Generating a PDF from HTML
  final pdfResponse = await api.chromium_pdf(
    body: {'html': '<h1>Hello Browserless!</h1>'}
  );
  // pdfResponse.bodyBytes contains the PDF data
}
```

### Using the WebSocket API

```dart
import 'package:browserless/browserless_api.dart';

void main() async {
  final wsApi = BrowserlessWebSocketApi(
    baseUrl: 'https://your-browserless-endpoint.com',
    defaultToken: 'your-browserless-token'
  );

  // Connect to the generic Chromium WebSocket endpoint
  final channel = wsApi.chromium();
  
  // Send CDP commands or use with Puppeteer/Playwright Dart ports
  // channel.sink.add(...);
}
```
