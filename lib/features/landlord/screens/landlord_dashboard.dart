import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:propflow_mobile/core/theme/app_theme.dart';
import 'package:propflow_mobile/core/widgets/animated_fade_in.dart';
import 'package:propflow_mobile/core/widgets/floating_navbar.dart';
import 'package:propflow_mobile/core/widgets/skeleton_card.dart';

class LandlordDashboard extends StatefulWidget {
  const LandlordDashboard({super.key});

  @override
  State<LandlordDashboard> createState() => _LandlordDashboardState();
}

class _LandlordDashboardState extends State<LandlordDashboard> {
  int _currentIndex = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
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
                  // Landlord Header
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
                      title: Text('Owner Portal', 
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
                          icon: const Icon(LucideIcons.wallet, color: AppTheme.textPrimary, size: 20),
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
                            child: _PremiumFinancialCard(),
                          ),
                          const SizedBox(height: 48),

                          ...[
                            // Portfolio Stats Grid
                            Row(
                              children: [
                                _buildMiniStat(context, label: 'Units', value: '48', icon: LucideIcons.building),
                                const SizedBox(width: 20),
                                _buildMiniStat(context, label: 'Tenants', value: '42', icon: LucideIcons.users),
                              ],
                            ),
                            const SizedBox(height: 48),

                            // Management Section
                            Text('Management', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 20),
                            _buildActionItem(
                              context,
                              icon: LucideIcons.plusCircle,
                              title: 'Add New Property',
                              color: AppTheme.primary,
                            ),
                            _buildActionItem(
                              context,
                              icon: LucideIcons.shieldCheck,
                              title: 'Assign Caretaker',
                              color: Colors.blueAccent,
                            ),
                            _buildActionItem(
                              context,
                              icon: LucideIcons.fileText,
                              title: 'Financial Reports',
                              color: Colors.orange,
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

  Widget _buildMiniStat(BuildContext context, {required String label, required String value, required IconData icon}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppTheme.cardSurface,
          borderRadius: BorderRadius.circular(32),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppTheme.primary, size: 20),
            ),
            const SizedBox(height: 20),
            Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -1)),
            Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, {required IconData icon, required String title, required Color color}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.12), width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 20),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, letterSpacing: -0.3)),
          const Spacer(),
          const Icon(LucideIcons.chevronRight, color: AppTheme.textSecondary, size: 18),
        ],
      ),
    );
  }
}

class _PremiumFinancialCard extends StatelessWidget {
  const _PremiumFinancialCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(44),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.12), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('TOTAL COLLECTIONS', 
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 2)),
              const Icon(LucideIcons.trendingUp, color: AppTheme.primary, size: 20),
            ],
          ),
          const SizedBox(height: 12),
          Text('KES 1,240,000', 
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontSize: 42,
              height: 1,
            )),
          const SizedBox(height: 32),
          Container(height: 1.5, color: Colors.grey.withValues(alpha: 0.08)),
          const SizedBox(height: 32),
          Row(
            children: [
              _buildSimpleStat('Occupancy', '88%', Colors.blueAccent),
              const Spacer(),
              _buildSimpleStat('Pending', 'KES 140k', AppTheme.error),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleStat(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: const TextStyle(color: AppTheme.textSecondary, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        const SizedBox(height: 6),
        Text(value, style: TextStyle(fontWeight: FontWeight.w900, color: color, fontSize: 20, letterSpacing: -0.5)),
      ],
    );
  }
}
