enum DeviceValidationError {
  androidOS,
  noNFCChip,
  unsecure,
  disabledNFC,
  outdatedVersion,
  developerMode,
  emulator,
}

extension DeviceValidationErrorMessage on DeviceValidationError {
  String get message {
    switch (this) {
      case DeviceValidationError.androidOS:
        return 'Use an Android device (iOS not supported)';
      case DeviceValidationError.noNFCChip:
        return 'Device does not have NFC chip';
      case DeviceValidationError.unsecure:
        return 'Use a secure, unmodified device';
      case DeviceValidationError.disabledNFC:
        return 'Enable NFC in device settings';
      case DeviceValidationError.outdatedVersion:
        return 'Update Android to version 10 or higher';
      case DeviceValidationError.developerMode:
        return 'Developer mode / USB debugging is enabled';
      case DeviceValidationError.emulator:
        return 'Use a physical device (emulator not supported)';
    }
  }
}

extension DeviceValidationErrorAction on DeviceValidationError {
  String get action {
    switch (this) {
      case DeviceValidationError.androidOS:
        return 'Learn more';
      case DeviceValidationError.noNFCChip:
        return 'Learn more';
      case DeviceValidationError.unsecure:
        return 'Learn more';
      case DeviceValidationError.disabledNFC:
        return 'Turn on';
      case DeviceValidationError.outdatedVersion:
        return 'Check for updates';
      case DeviceValidationError.developerMode:
        return 'Turn off';
      case DeviceValidationError.emulator:
        return 'Learn more';
    }
  }
}
