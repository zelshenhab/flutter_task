import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/subscription_model.dart';
import '../services/subscription_service.dart';
import 'onboarding_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedTab = 0;
  SubscriptionPlan? _plan;

  @override
  void initState() {
    super.initState();
    _loadPlan();
  }

  Future<void> _loadPlan() async {
    final plan = await SubscriptionService.getSubscriptionPlan();
    if (mounted) setState(() => _plan = plan);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _selectedTab == 0 ? _buildHomeTab() : _buildProfileTab(),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(
          top: BorderSide(
            color: AppTheme.cardColor,
            width: 1,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (i) => setState(() => _selectedTab = i),
        backgroundColor: Colors.transparent,
        selectedItemColor: AppTheme.primary,
        unselectedItemColor: AppTheme.textSecondary.withValues(alpha:0.5),
        elevation: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildHomeHeader()),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          sliver: SliverToBoxAdapter(child: _buildPremiumBanner()),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Featured Content',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(24),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildContentCard(_contentItems[index]),
              childCount: _contentItems.length,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHomeHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Good morning 👋',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Welcome back!',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ],
            ),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primary, Color(0xFF3B37CC)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Text('P', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumBanner() {
    final planName =
        _plan == SubscriptionPlan.yearly ? 'Yearly Plan' : 'Monthly Plan';
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6C63FF), Color(0xFF3B37CC)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha:0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha:0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Text('⭐', style: TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Premium Active',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  planName,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha:0.8),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha:0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              'Active ✓',
              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentCard(ContentItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: item.gradientColors),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(item.emoji, style: const TextStyle(fontSize: 26)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            color: AppTheme.textSecondary.withValues(alpha:0.4),
            size: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileTab() {
    final planName =
        _plan == SubscriptionPlan.yearly ? 'Yearly Plan 🔥' : 'Monthly Plan';

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Profile', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 32),
          Center(
            child: Column(
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        colors: [AppTheme.primary, Color(0xFF3B37CC)]),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Center(
                    child: Text('P',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Premium User',
                    style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(planName,
                    style: const TextStyle(
                        color: AppTheme.primary, fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: 40),
          _buildProfileItem(Icons.star_rounded, 'Subscription', planName),
          _buildProfileItem(Icons.notifications_rounded, 'Notifications', 'On'),
          _buildProfileItem(Icons.privacy_tip_rounded, 'Privacy Policy', ''),
          _buildProfileItem(Icons.help_rounded, 'Help & Support', ''),
          const Spacer(),
          OutlinedButton(
            onPressed: () async {
              await SubscriptionService.clearSubscription();
              if (mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const OnboardingScreen()),
                  (route) => false,
                );
              }
            },
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 56),
              side: const BorderSide(color: Colors.redAccent, width: 1.5),
              foregroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text('Reset (Clear Subscription)',
                style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primary, size: 22),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w500),
          ),
          const Spacer(),
          if (value.isNotEmpty)
            Text(value,
                style: const TextStyle(
                    color: AppTheme.textSecondary, fontSize: 13)),
          const SizedBox(width: 8),
          Icon(Icons.arrow_forward_ios_rounded,
              color: AppTheme.textSecondary.withValues(alpha:0.3), size: 14),
        ],
      ),
    );
  }

  final List<ContentItem> _contentItems = [
    const ContentItem(
      emoji: '📚',
      title: 'Premium Learning Path',
      subtitle: '12 lessons · Exclusive content',
      gradientColors: [Color(0xFF6C63FF), Color(0xFF3B37CC)],
    ),
    const ContentItem(
      emoji: '🎯',
      title: 'Goal Tracker Pro',
      subtitle: 'Track unlimited goals & habits',
      gradientColors: [Color(0xFF03DAC6), Color(0xFF018786)],
    ),
    const ContentItem(
      emoji: '🔥',
      title: 'Daily Challenges',
      subtitle: 'New challenge every day',
      gradientColors: [Color(0xFFFF6B6B), Color(0xFFEE5A24)],
    ),
    const ContentItem(
      emoji: '📊',
      title: 'Analytics Dashboard',
      subtitle: 'Deep insights & progress reports',
      gradientColors: [Color(0xFFFFD700), Color(0xFFFF8C00)],
    ),
    const ContentItem(
      emoji: '🤝',
      title: 'Community Access',
      subtitle: 'Connect with 10k+ members',
      gradientColors: [Color(0xFF9B59B6), Color(0xFF6C3483)],
    ),
  ];
}

class ContentItem {
  final String emoji;
  final String title;
  final String subtitle;
  final List<Color> gradientColors;

  const ContentItem({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.gradientColors,
  });
}