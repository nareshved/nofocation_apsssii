import 'package:local_auth/local_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LockService {
  static const String _pinKey = 'notification_vault_pin';
  static const String _lockEnabledKey = 'notification_vault_lock_enabled';
  static const String _authTypeKey = 'notification_vault_auth_type';

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final LocalAuthentication _localAuth = LocalAuthentication();

  /// Check if lock is enabled
  Future<bool> isLockEnabled() async {
    final value = await _secureStorage.read(key: _lockEnabledKey);
    return value == 'true';
  }

  /// Enable lock with PIN
  Future<bool> enableLock(String pin) async {
    try {
      await _secureStorage.write(key: _pinKey, value: pin);
      await _secureStorage.write(key: _lockEnabledKey, value: 'true');
      await _secureStorage.write(key: _authTypeKey, value: 'pin');
      return true;
    } catch (e) {
      // ignore: avoid_print
      print('Error enabling lock: $e');
      return false;
    }
  }

  /// Disable lock
  Future<void> disableLock() async {
    await _secureStorage.delete(key: _pinKey);
    await _secureStorage.write(key: _lockEnabledKey, value: 'false');
  }

  /// Verify PIN
  Future<bool> verifyPIN(String pin) async {
    try {
      final storedPin = await _secureStorage.read(key: _pinKey);
      return storedPin == pin;
    } catch (e) {
      return false;
    }
  }

  /// Check if PIN is set
  Future<bool> hasPIN() async {
    final storedPin = await _secureStorage.read(key: _pinKey);
    return storedPin != null && storedPin.isNotEmpty;
  }

  /// Authenticate using fingerprint/face
  Future<bool> authenticateWithBiometrics() async {
    try {
      final bool canCheckBiometrics = await _localAuth.canCheckBiometrics;
      if (!canCheckBiometrics) {
        return false;
      }

      final bool didAuthenticate = await _localAuth.authenticate(
        localizedReason: 'Please authenticate to access Notification Vault',
      );

      return didAuthenticate;
    } catch (e) {
      // ignore: avoid_print
      print('Biometric authentication error: $e');
      return false;
    }
  }

  /// Change PIN
  Future<bool> changePIN(String oldPin, String newPin) async {
    try {
      final isValid = await verifyPIN(oldPin);
      if (!isValid) {
        return false;
      }
      await _secureStorage.write(key: _pinKey, value: newPin);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Get authentication type (pin, biometric, both)
  Future<String> getAuthType() async {
    return await _secureStorage.read(key: _authTypeKey) ?? 'pin';
  }
}
