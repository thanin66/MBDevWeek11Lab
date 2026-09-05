import 'package:flutter/material.dart';
import 'package:openid_client/openid_client_browser.dart';

// Must match the OIDC client registered in backend2 (see backend2/seed.py).
// The redirect_uri registered there is http://localhost:50000, so this app
// must be run with: flutter run -d chrome --web-port 50000
const String issuerUrl = 'http://localhost:8002';
const String clientId = 'REPLACE_WITH_CLIENT_ID_FROM_BACKEND2';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'frontend2 — OIDC Login',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const OidcHomePage(),
    );
  }
}

class OidcHomePage extends StatefulWidget {
  const OidcHomePage({super.key});

  @override
  State<OidcHomePage> createState() => _OidcHomePageState();
}

class _OidcHomePageState extends State<OidcHomePage> {
  Credential? _credential;
  UserInfo? _userInfo;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tryRestoreSession();
  }

  Future<void> _tryRestoreSession() async {
    try {
      final issuer = await Issuer.discover(Uri.parse(issuerUrl));
      final client = Client(issuer, clientId);
      final authenticator = Authenticator(
        client,
        scopes: ['openid', 'profile', 'email'],
      );
      // If we're returning from the Django login/consent redirect, this
      // resolves with a real Credential. On first load it resolves to null.
      final credential = await authenticator.credential;
      if (credential != null) {
        final info = await credential.getUserInfo();
        setState(() {
          _credential = credential;
          _userInfo = info;
          _loading = false;
        });
      } else {
        setState(() => _loading = false);
      }
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _signIn() async {
    final issuer = await Issuer.discover(Uri.parse(issuerUrl));
    final client = Client(issuer, clientId);
    final authenticator = Authenticator(
      client,
      scopes: ['openid', 'profile', 'email'],
    );
    // Redirects the browser to Django's /authorize/ endpoint. The page
    // reloads afterwards and _tryRestoreSession picks up the credential.
    authenticator.authorize();
  }

  void _signOut() {
    setState(() {
      _credential = null;
      _userInfo = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in with OIDC (backend2)')),
      body: Center(
        child: _loading
            ? const CircularProgressIndicator()
            : _error != null
                ? Text(_error!, style: const TextStyle(color: Colors.red))
                : _userInfo == null
                    ? ElevatedButton.icon(
                        icon: const Icon(Icons.login),
                        label: const Text('Sign in with OIDC'),
                        onPressed: _signIn,
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.verified_user, size: 48, color: Colors.teal),
                          const SizedBox(height: 12),
                          Text('Signed in as ${_userInfo!.name ?? _userInfo!.preferredUsername}'),
                          Text(_userInfo!.email ?? ''),
                          const SizedBox(height: 20),
                          OutlinedButton(onPressed: _signOut, child: const Text('Sign out')),
                        ],
                      ),
      ),
    );
  }
}
