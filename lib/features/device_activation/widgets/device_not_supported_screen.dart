import 'package:flutter/material.dart';
import 'package:flutter_exam/features/device_activation/helpers/device_validation_error.dart';
import 'package:flutter_exam/features/device_activation/services/activation_service.dart';
import 'package:google_fonts/google_fonts.dart';

class DeviceNotSupportedScreenArgs {
  DeviceNotSupportedScreenArgs({required this.errors});
  final List<DeviceValidationError> errors;
}

class DeviceNotSupportedScreen extends StatelessWidget {
  const DeviceNotSupportedScreen({required this.args, super.key});

  static const String routeName = '/device-not-supported-screen';

  final DeviceNotSupportedScreenArgs args;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    Align(
                      alignment: Alignment.topLeft,
                      child: Icon(
                        Icons.settings,
                        size: 80,
                        color: Colors.grey[700],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "Device not supported",
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (args.errors.contains(
                                DeviceValidationError.androidOS,
                              ) ||
                              args.errors.contains(
                                DeviceValidationError.noNFCChip,
                              ) ||
                              args.errors.contains(
                                DeviceValidationError.unsecure,
                              )) ...[
                            RequirementSection(
                              title: "Meets hardware requirements",
                              items: [
                                /// Not android
                                if (args.errors.contains(
                                  DeviceValidationError.androidOS,
                                ))
                                  RequirementItem(
                                    error: DeviceValidationError.androidOS,
                                  ),

                                /// No NFC
                                if (args.errors.contains(
                                  DeviceValidationError.noNFCChip,
                                ))
                                  RequirementItem(
                                    error: DeviceValidationError.noNFCChip,
                                  ),

                                /// Rooted / Jailbroken
                                if (args.errors.contains(
                                  DeviceValidationError.unsecure,
                                ))
                                  RequirementItem(
                                    error: DeviceValidationError.unsecure,
                                  ),
                              ],
                            ),

                            SizedBox(height: 20),
                          ],

                          if (args.errors.contains(
                                DeviceValidationError.disabledNFC,
                              ) ||
                              args.errors.contains(
                                DeviceValidationError.outdatedVersion,
                              ) ||
                              args.errors.contains(
                                DeviceValidationError.developerMode,
                              ))
                            RequirementSection(
                              title: "Meets system requirements",
                              items: [
                                /// NFC disabled
                                if (args.errors.contains(
                                  DeviceValidationError.disabledNFC,
                                ))
                                  RequirementItem(
                                    error: DeviceValidationError.disabledNFC,
                                    action: () {
                                      ActivationService.openNfcSettings();
                                    },
                                  ),

                                /// Outdated Version
                                if (args.errors.contains(
                                  DeviceValidationError.outdatedVersion,
                                ))
                                  RequirementItem(
                                    error:
                                        DeviceValidationError.outdatedVersion,
                                  ),

                                /// Developer Mode
                                if (args.errors.contains(
                                  DeviceValidationError.developerMode,
                                ))
                                  RequirementItem(
                                    error: DeviceValidationError.developerMode,
                                    action: () {
                                      ActivationService.openDeveloperOptions();
                                    },
                                  ),

                                /// Emulator
                                if (args.errors.contains(
                                  DeviceValidationError.emulator,
                                ))
                                  RequirementItem(
                                    error: DeviceValidationError.emulator,
                                  ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF28d78c),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Got it",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RequirementSection extends StatelessWidget {
  final String title;
  final List<RequirementItem> items;

  const RequirementSection({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.warning_rounded, color: Color(0xFFfa737a)),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        ...items.map((item) => item),
      ],
    );
  }
}

class RequirementItem extends StatelessWidget {
  final DeviceValidationError error;
  final VoidCallback? action;

  const RequirementItem({super.key, required this.error, this.action});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            error.message,
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.black87),
          ),
          GestureDetector(
            onTap: action,
            child: Text(
              error.action,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Color(0xFF08a03d),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
