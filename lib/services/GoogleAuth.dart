import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  static final GoogleAuthService instance = GoogleAuthService._();
  GoogleAuthService._();

  final _googleSignIn = GoogleSignIn.instance;
  bool _initialized = false;
  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    await _googleSignIn.initialize(
      serverClientId: "1077248184183-qcmn54cfd8isboheutlprnf21h4ovjdm.apps.googleusercontent.com",
    );
    _initialized = true;
  }

  Future<String?> signInAndGetIdToken() async {
    await _ensureInitialized();
    final account = await _googleSignIn.authenticate();
    final idToken = account.authentication.idToken;
    return idToken;
  }
}
