import 'package:flutter/material.dart';
import 'package:flutter_exam/features/device_activation/helpers/device_validation_error.dart';
import 'package:flutter_exam/features/device_activation/services/activation_service.dart';
import 'package:flutter_exam/features/device_activation/widgets/device_not_supported_screen.dart';
import 'package:flutter_exam/features/device_activation/widgets/feature_item.dart';
import 'package:flutter_exam/features/signature_capture/widgets/signature_bottom_sheet.dart';
import 'package:google_fonts/google_fonts.dart';

class DeviceActivationScreen extends StatelessWidget {
  const DeviceActivationScreen({super.key});
  static const String routeName = '/device-activation-screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF020024),
                  Color(0xFF0f2027),
                  Color(0xFF2c5364),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Icon(Icons.close, color: Colors.white),
                  ),

                  const SizedBox(height: 20),

                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                      children: const [
                        TextSpan(
                          text: "Start using\n",
                          style: TextStyle(color: Colors.white),
                        ),
                        TextSpan(
                          text: "lorem ipsum",
                          style: TextStyle(color: Color(0xFF32E9AF)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Column(
                      children: const [
                        FeatureItem(
                          icon: Icons.description_outlined,
                          title: "Lorem ipsum dolor",
                          subtitle:
                              "Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
                        ),
                        SizedBox(height: 20),
                        FeatureItem(
                          icon: Icons.lock_outline,
                          title: "Consectetur adipiscing",
                          subtitle:
                              "Ut enim ad minim veniam, quis nostrud exercitation ullamco.",
                        ),
                        SizedBox(height: 20),
                        FeatureItem(
                          icon: Icons.bookmark_border,
                          title: "Tempor incididunt",
                          subtitle:
                              "Duis aute irure dolor in reprehenderit in voluptate.",
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF28BF81),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        handleActivateNow(context);
                      },
                      child: Text(
                        "Activate now",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Center(
                    child: Text.rich(
                      TextSpan(
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                        children: const [
                          TextSpan(text: "By continuing, you agree to our "),
                          TextSpan(
                            text: "terms and conditions",
                            style: TextStyle(color: Color(0xFF28BF81)),
                          ),
                          TextSpan(text: " and "),
                          TextSpan(
                            text: "privacy policy",
                            style: TextStyle(color: Color(0xFF28BF81)),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> handleActivateNow(BuildContext context) async {
  List<DeviceValidationError> errors = await ActivationService.validateDevice();
  if (context.mounted) {
    if (errors.isNotEmpty) {
      debugPrint(errors.toString());
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DeviceNotSupportedScreen(
            args: DeviceNotSupportedScreenArgs(errors: errors),
          ),
        ),
      );
    } else {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => const SignatureBottomSheet(),
      );
    }
  }
}
