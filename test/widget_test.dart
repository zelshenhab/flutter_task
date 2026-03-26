import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:subscription_app/models/subscription_model.dart';
import 'package:subscription_app/screens/main_screen.dart';
import 'package:subscription_app/screens/onboarding_screen.dart';
import 'package:subscription_app/screens/paywall_screen.dart';
import 'package:subscription_app/services/subscription_service.dart';
import 'package:subscription_app/theme/app_theme.dart';

Widget buildTestApp(Widget screen) {
  return MaterialApp(
    theme: AppTheme.darkTheme,
    home: screen,
  );
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  group('Onboarding', () {
    testWidgets('Shows first page content', (tester) async {
      await tester.pumpWidget(buildTestApp(const OnboardingScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(find.text('Continue'), findsOneWidget);
    });

    testWidgets('Continue navigates to page 2', (tester) async {
      await tester.pumpWidget(buildTestApp(const OnboardingScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
    });

    testWidgets('Get Started navigates to PaywallScreen', (tester) async {
      await tester.pumpWidget(buildTestApp(const OnboardingScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      expect(find.byType(PaywallScreen), findsOneWidget);
    });

    testWidgets('Skip goes directly to PaywallScreen', (tester) async {
      await tester.pumpWidget(buildTestApp(const OnboardingScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      expect(find.byType(PaywallScreen), findsOneWidget);
    });
  });

  group('Paywall', () {
    testWidgets('Both plans are shown', (tester) async {
      await tester.pumpWidget(buildTestApp(const PaywallScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Monthly'), findsOneWidget);
      expect(find.text('Yearly'), findsOneWidget);
    });

    testWidgets('SAVE 50% badge is visible', (tester) async {
      await tester.pumpWidget(buildTestApp(const PaywallScreen()));
      await tester.pumpAndSettle();

      expect(find.text('SAVE 50%'), findsOneWidget);
    });

    testWidgets('Continue shows loading indicator', (tester) async {
      await tester.pumpWidget(buildTestApp(const PaywallScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Continue'));
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('After loading shows success dialog', (tester) async {
      await tester.pumpWidget(buildTestApp(const PaywallScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to Premium!'), findsOneWidget);
    });

    testWidgets('Explore Premium navigates to MainScreen', (tester) async {
      await tester.pumpWidget(buildTestApp(const PaywallScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Explore Premium'));
      await tester.pumpAndSettle();

      expect(find.byType(MainScreen), findsOneWidget);
    });
  });


  group('MainScreen', () {
    testWidgets('Shows home tab by default', (tester) async {
      await tester.pumpWidget(buildTestApp(const MainScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Welcome back!'), findsOneWidget);
      expect(find.text('Featured Content'), findsOneWidget);
    });

    testWidgets('Bottom nav switches to profile tab', (tester) async {
      await tester.pumpWidget(buildTestApp(const MainScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.person_rounded));
      await tester.pumpAndSettle();

      expect(find.text('Profile'), findsOneWidget);
    });
  });


  group('SubscriptionService', () {
    test('hasActiveSubscription returns false by default', () async {
      final result = await SubscriptionService.hasActiveSubscription();
      expect(result, false);
    });

    test('isOnboardingDone returns false by default', () async {
      final result = await SubscriptionService.isOnboardingDone();
      expect(result, false);
    });

    test('purchaseSubscription saves correctly', () async {
      await SubscriptionService.purchaseSubscription(SubscriptionPlan.yearly);
      expect(await SubscriptionService.hasActiveSubscription(), true);
    });

    test('getSubscriptionPlan returns correct plan', () async {
      await SubscriptionService.purchaseSubscription(SubscriptionPlan.yearly);
      expect(await SubscriptionService.getSubscriptionPlan(),
          SubscriptionPlan.yearly);
    });

    test('clearSubscription removes data', () async {
      await SubscriptionService.purchaseSubscription(SubscriptionPlan.monthly);
      await SubscriptionService.clearSubscription();
      expect(await SubscriptionService.hasActiveSubscription(), false);
    });

    test('completeOnboarding saves flag', () async {
      await SubscriptionService.completeOnboarding();
      expect(await SubscriptionService.isOnboardingDone(), true);
    });
  });
}
