enum SubscriptionPlan { monthly, yearly }

class SubscriptionModel {
  final SubscriptionPlan plan;
  final String title;
  final String price;
  final String pricePerMonth;
  final String? badge;
  final bool isBestValue;

  const SubscriptionModel({
    required this.plan,
    required this.title,
    required this.price,
    required this.pricePerMonth,
    this.badge,
    this.isBestValue = false,
  });

  static const monthly = SubscriptionModel(
    plan: SubscriptionPlan.monthly,
    title: 'Monthly',
    price: '\$9.99',
    pricePerMonth: '\$9.99 / month',
  );

  static const yearly = SubscriptionModel(
    plan: SubscriptionPlan.yearly,
    title: 'Yearly',
    price: '\$59.99',
    pricePerMonth: '\$4.99 / month',
    badge: 'SAVE 50%',
    isBestValue: true,
  );
}