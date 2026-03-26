import 'package:shared_preferences/shared_preferences.dart';
import '../models/subscription_model.dart';

class SubscriptionService {
  static const String _keyHasSubscription = 'has_subscription';
  static const String _keySubscriptionPlan = 'subscription_plan';
  static const String _keyOnboardingDone = 'onboarding_done';

  static Future<bool> hasActiveSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyHasSubscription) ?? false;
  }

  static Future<bool> isOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingDone) ?? false;
  }

  static Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingDone, true);
  }

  static Future<void> purchaseSubscription(SubscriptionPlan plan) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyHasSubscription, true);
    await prefs.setString(_keySubscriptionPlan, plan.name);
  }

  static Future<SubscriptionPlan?> getSubscriptionPlan() async {
    final prefs = await SharedPreferences.getInstance();
    final planName = prefs.getString(_keySubscriptionPlan);
    if (planName == null) return null;
    return SubscriptionPlan.values.firstWhere(
      (p) => p.name == planName,
      orElse: () => SubscriptionPlan.monthly,
    );
  }

  static Future<void> clearSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyHasSubscription);
    await prefs.remove(_keySubscriptionPlan);
  }
}