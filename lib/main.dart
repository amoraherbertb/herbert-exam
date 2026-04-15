import 'package:flutter/material.dart';
import 'package:flutter_exam/features/device_activation/widgets/device_activation_screen.dart';
import 'package:flutter_exam/features/device_activation/widgets/device_not_supported_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(textTheme: GoogleFonts.poppinsTextTheme()),
      home: const DeviceActivationScreen(),
      onGenerateRoute: (settings) {
        return PageTransition(
          ctx: context,
          type: PageTransitionType.rightToLeftWithFade,
          duration: const Duration(milliseconds: 500),
          settings: settings,
          child: buildScreen(context, settings),
        );
      },
    );
  }

  Widget buildScreen(BuildContext context, RouteSettings settings) {
    var arguments = <String, dynamic>{};
    if (settings.arguments != null &&
        settings.arguments! is Map<String, dynamic>) {
      arguments = settings.arguments! as Map<String, dynamic>;
    }

    switch (settings.name) {
      case DeviceActivationScreen.routeName:
        return DeviceActivationScreen();
      case DeviceNotSupportedScreen.routeName:
        final args = settings.arguments as DeviceNotSupportedScreenArgs;
        return DeviceNotSupportedScreen(args: args);
    }

    return Scaffold(
      body: InkWell(
        onTap: Navigator.of(context).pop,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          color: Colors.black.withAlpha(204),
          alignment: Alignment.center,
          child: const Text(
            'In development!',
            style: TextStyle(fontSize: 32.0, color: Colors.red),
          ),
        ),
      ),
    );
  }
}
