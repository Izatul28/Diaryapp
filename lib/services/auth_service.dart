import 'package:local_auth/local_auth.dart';

class AuthService {
  static final _auth = LocalAuthentication();

  static Future<bool> authenticate() async {
    // Semak jika peranti menyokong biometrik
    final isAvailable = await _auth.canCheckBiometrics;
    final isDeviceSupported = await _auth.isDeviceSupported();

    if (!isAvailable && !isDeviceSupported) return false;

    try {
      return await _auth.authenticate(
        localizedReason: 'Please authenticate to access your diary',
        options: const AuthenticationOptions(
          stickyAuth: true, // Kekalkan pengesahan jika app ke background
          biometricOnly: true, // Gunakan biometrik sahaja (tiada PIN/Pattern)
        ),
      );
    } catch (e) {
      return false;
    }
  }
}