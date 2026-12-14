import 'dart:async';

import 'package:parla_client/parla_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

// When you are running the app on a physical device, you need to set the
// server URL to the IP address of your computer. You can find the IP
// address by running `ipconfig` on Windows or `ifconfig` on Mac/Linux.
//
// You can set the variable when running or building your app like this:
// E.g. `flutter run --dart-define=SERVER_URL=https://api.example.com/`.
//
// Otherwise, the server URL is fetched from the assets/config.json file or
// defaults to http://$localhost:8080/ if not found.
final serverUrl = getServerUrl();

/// Sets up a global client object that can be used to talk to the server from
/// anywhere in our app. The client is generated from your server code
/// and is set up to connect to a Serverpod running on a local server on
/// the default port. You will need to modify this to connect to staging or
/// production servers.
/// In a larger app, you may want to use the dependency injection of your choice
/// instead of using a global client object. This is just a simple example.
late final Client client;

/// How long the app waits for one server call (AI answers are the slowest).
const callTimeout = Duration(seconds: 70);

Future<void> initializeClient() async {
  // AI answers take 20-40 seconds, so the default 20-second call timeout
  // gave up before they arrived. The server stops waiting for the AI after
  // 55 seconds, inside the load balancer's 60-second idle timeout.
  client = Client(await serverUrl, connectionTimeout: callTimeout)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  // Read the saved session before the first screen decides where to go:
  // without it, a slow Keychain read made a signed-in user look signed out
  // and sent them through the welcome, age, country and consent screens on
  // every launch. Checking the session with the server can take a while,
  // so that part stays in the background (it signs out if the server no
  // longer accepts the session).
  try {
    await client.auth.restore();
  } on Object {
    // An unreadable store must not stop the app from opening; the user
    // signs in again.
  }
  unawaited(_validateSession());
}

Future<void> _validateSession() async {
  try {
    await client.auth.validateAuthentication(
      timeout: const Duration(seconds: 2),
    );
  } on Object {
    // Offline or a slow server: keep the saved session and try again on the
    // next call.
  }
}
