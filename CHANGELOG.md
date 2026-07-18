## 1.0.0

- **Initial Release:** Fully-typed Dart SDK for Browserless.
- **Dynamic Generation:** Added a code generator (`generator/generator.dart`) that fetches the live `swagger.json` from the Browserless endpoint using credentials from `.env`.
- **Distinct Clients:** Separated the SDK into `BrowserlessHttpApi` (for REST methods) and `BrowserlessWebSocketApi` (for WebSocket connections).
- **Type Safety:** Automatically generated data transfer objects (DTOs) with `fromJson` and `toJson` support.
- **Testing:** Extensive integration tests added for HTTP and WebSocket endpoints (requires local `.env` to run).
