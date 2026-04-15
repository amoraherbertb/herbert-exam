import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_exam/features/device_activation/helpers/device_validation_error.dart';
import 'package:flutter_root_jailbreak_checker/flutter_root_jailbreak_checker.dart';
import 'package:android_intent_plus/android_intent.dart';
import 'package:flutter/services.dart';

class ActivationService {
  static const _securityChannel = MethodChannel('device.security/checks');
  static const _nfcChannel = MethodChannel('nfc_checker');

  static Future<List<DeviceValidationError>> validateDevice() async {
    List<DeviceValidationError> errors = [];

    /// 1. Android check
    if (!Platform.isAndroid) {
      errors.add(DeviceValidationError.androidOS);
      return errors;
    }

    /// 2. NFC check
    final bool hasNfc = await _nfcChannel.invokeMethod('hasNfc');
    if (!hasNfc) {
      errors.add(DeviceValidationError.noNFCChip);
    } else {
      final bool isNfcEnabled = await _nfcChannel.invokeMethod('isNfcEnabled');
      if (!isNfcEnabled) {
        errors.add(DeviceValidationError.disabledNFC);
      }
    }

    /// 4. Developer mode
    bool isDevMode = false;
    try {
      isDevMode = await _securityChannel.invokeMethod('isDeveloperMode');
    } catch (_) {
      isDevMode = false;
    }

    if (isDevMode) {
      errors.add(DeviceValidationError.developerMode);
    }

    /// Root/Jailbroken detection
    final result = await FlutterRootJailbreakChecker().checkOfflineIntegrity();
    bool isRooted = !result.isSecure();

    if (isRooted) {
      errors.add(DeviceValidationError.unsecure);
    }

    /// 5. Android version
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;

    if (androidInfo.version.sdkInt < 29) {
      errors.add(DeviceValidationError.outdatedVersion);
    }

    /// 6. Emulator detection
    bool isEmulator =
        !androidInfo.isPhysicalDevice ||
        androidInfo.fingerprint.toLowerCase().contains("generic") ||
        androidInfo.model.toLowerCase().contains("sdk") ||
        androidInfo.hardware.toLowerCase().contains("goldfish") ||
        androidInfo.product.toLowerCase().contains("sdk");

    if (isEmulator) {
      errors.add(DeviceValidationError.emulator);
    }

    return errors;
  }

  /// Open NFC settings
  static Future<void> openNfcSettings() async {
    final intent = AndroidIntent(action: 'android.settings.NFC_SETTINGS');
    await intent.launch();
  }

  /// Open Developer options
  static Future<void> openDeveloperOptions() async {
    try {
      final intent = AndroidIntent(
        action: 'android.settings.APPLICATION_DEVELOPMENT_SETTINGS',
      );
      await intent.launch();
    } catch (_) {
      final fallback = AndroidIntent(action: 'android.settings.SETTINGS');
      await fallback.launch();
    }
  }
}
