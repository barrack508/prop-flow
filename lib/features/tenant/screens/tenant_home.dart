import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:propflow_mobile/core/theme/app_theme.dart';
import 'package:propflow_mobile/features/tenant/screens/report_issue_screen.dart';
import 'package:propflow_mobile/core/widgets/animated_fade_in.dart';
import 'package:propflow_mobile/core/widgets/floating_navbar.dart';
import 'package:propflow_mobile/core/widgets/skeleton_card.dart';

class TenantHomeScreen extends StatefulWidget {
  const TenantHomeScreen({super.key});

  @override
  State<TenantHomeScreen> createState() => _TenantHomeScreenState();
}

class _TenantHomeScreenState extends State<TenantHomeScreen> {
  int _currentIndex = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Simulate high-end loading experience
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          _isLoading 
            ? const SafeArea(child: DashboardSkeleton())
            : CustomScrollView(
                slivers: [
                  // App Bar with airy design
                  SliverAppBar(
                    expandedHeight: 140,
                    floating: false,
                    pinned: true,
                    elevation: 0,
                    backgroundColor: Colors.white,
                    surfaceTintColor: Colors.white,
                    flexibleSpace: FlexibleSpaceBar(
                      centerTitle: false,
                      titlePadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                      title: Text('Hey, James', 
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          fontSize: 26,
                          letterSpacing: -1,
                        )),
                    ),
                    actions: [
                      Container(
                        margin: const EdgeInsets.only(right: 16),
                        decoration: BoxDecoration(
                          color: AppTheme.cardSurface,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(LucideIcons.bell, color: AppTheme.textPrimary, size: 20),
                        ),
                      ),
                    ],
                  ),

                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 120),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AnimatedFadeIn(
                            child: _PremiumPaymentCard(),
                          ),
                          const SizedBox(height: 48),
                          
                          ...[
                            Text('Actions', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                _buildQuickAction(
                                  context, 
                                  icon: LucideIcons.wrench, 
                                  label: 'Maintain',
                                  color: AppTheme.primary,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const ReportIssueScreen()),
                                    );
                                  },
                                ),
                                const SizedBox(width: 16),
                                _buildQuickAction(
                                  context, 
                                  icon: LucideIcons.history, 
                                  label: 'History',
                                  color: AppTheme.textSecondary,
                                  onTap: () {},
                                ),
                              ],
                            ),
                            const SizedBox(height: 48),
                            
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Activity', style: Theme.of(context).textTheme.titleLarge),
                                TextButton(
                                  onPressed: () {}, 
                                  child: const Text('View All', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800))
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _buildActivityItem(
                              context, 
                              title: 'January Rent', 
                              date: 'Paid Jan 01', 
                              amount: 'KES 35,000',
                              isPositive: true,
                            ),
                            _buildActivityItem(
                              context, 
                              title: 'Faucet Leak', 
                              date: 'Resolved Dec 15', 
                              amount: 'Fixed',
                              isStatus: true,
                            ),
                          ].animateStaggered(startDelay: const Duration(milliseconds: 200)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
          
          if (!_isLoading)
            FloatingNavbar(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
            ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(BuildContext context, {
    required IconData icon, 
    required String label, 
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.grey.withValues(alpha: 0.12), width: 1.5),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(height: 14),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityItem(BuildContext context, {
    required String title, 
    required String date, 
    String? amount,
    bool isPositive = false,
    bool isStatus = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardSurface,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              isStatus ? LucideIcons.checkCircle2 : LucideIcons.receipt,
              color: isStatus ? AppTheme.primary : AppTheme.textSecondary,
              size: 18,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: -0.3)),
                const SizedBox(height: 4),
                Text(date, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          if (amount != null)
            Text(
              amount,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 15,
                color: isPositive ? AppTheme.primary : AppTheme.textPrimary,
              ),
            ),
        ],
      ),
    );
  }
}

class _PremiumPaymentCard extends StatelessWidget {
  const _PremiumPaymentCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.textPrimary,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: AppTheme.textPrimary.withValues(alpha: 0.25),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('CURRENT BALANCE', 
            style: TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 2)),
          const SizedBox(height: 12),
          Text('KES 35,000', 
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Colors.white,
              fontSize: 48,
              height: 1,
            )),
          const SizedBox(height: 48),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('DUE DATE', style: TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                  const SizedBox(height: 6),
                  Text('Feb 01, 2026', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
                ],
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  minimumSize: const Size(120, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
                child: const Text('Pay Now', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
