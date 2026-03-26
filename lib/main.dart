import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding_screen.dart';
import 'screens/paywall_screen.dart';
import 'screens/main_screen.dart';
import 'services/subscription_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  final hasSubscription = await SubscriptionService.hasActiveSubscription();
  final onboardingDone = await SubscriptionService.isOnboardingDone();

  runApp(MyApp(
    hasSubscription: hasSubscription,
    onboardingDone: onboardingDone,
  ));
}

class MyApp extends StatelessWidget {
  final bool hasSubscription;
  final bool onboardingDone;

  const MyApp({
    super.key,
    required this.hasSubscription,
    required this.onboardingDone,
  });

  @override
  Widget build(BuildContext context) {
    Widget homeScreen;

    if (hasSubscription) {
      homeScreen = const MainScreen();
    } else if (onboardingDone) {
      homeScreen = const PaywallScreen();
    } else {
      homeScreen = const OnboardingScreen();
    }

    return MaterialApp(
      title: 'Premium App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: homeScreen,
    );
  }
}
