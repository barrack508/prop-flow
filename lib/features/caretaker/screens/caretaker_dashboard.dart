import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:propflow_mobile/core/theme/app_theme.dart';
import 'package:propflow_mobile/core/widgets/animated_fade_in.dart';
import 'package:propflow_mobile/core/widgets/floating_navbar.dart';
import 'package:propflow_mobile/core/widgets/skeleton_card.dart';

class CaretakerDashboard extends StatefulWidget {
  const CaretakerDashboard({super.key});

  @override
  State<CaretakerDashboard> createState() => _CaretakerDashboardState();
}

class _CaretakerDashboardState extends State<CaretakerDashboard> {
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
                  // Caretaker Header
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
                      title: Text('Caretaker Hub', 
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
                          icon: const Icon(LucideIcons.scanLine, color: AppTheme.textPrimary, size: 20),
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
                            child: _PremiumStatsOverview(),
                          ),
                          const SizedBox(height: 48),

                          ...[
                            // Maintenance Tickets Section
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Critical Repairs', style: Theme.of(context).textTheme.titleLarge),
                                TextButton(
                                  onPressed: () {}, 
                                  child: const Text('View All', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800))
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            _buildRepairTicket(
                              context,
                              unit: 'Unit B-12',
                              issue: 'Water pipe burst in kitchen',
                              priority: 'High',
                              time: '14 mins ago',
                              status: 'Pending',
                            ),
                            _buildRepairTicket(
                              context,
                              unit: 'Unit A-05',
                              issue: 'Electrical spark in sub-meter',
                              priority: 'High',
                              time: '1 hr ago',
                              status: 'Active',
                            ),
                            const SizedBox(height: 48),

                            // Property Management Tools
                            Text('Quick Tools', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 20),
                            _buildToolItem(context, icon: LucideIcons.userPlus, title: 'Onboard New Tenant'),
                            _buildToolItem(context, icon: LucideIcons.zap, title: 'Input Utility Readings'),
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

  Widget _buildRepairTicket(BuildContext context, {
    required String unit,
    required String issue,
    required String priority,
    required String time,
    required String status,
  }) {
    final isPending = status == 'Pending';
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isPending ? AppTheme.primary.withValues(alpha: 0.2) : Colors.grey.withValues(alpha: 0.12),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: (priority == 'High' ? AppTheme.error : Colors.orange).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  priority.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: priority == 'High' ? AppTheme.error : Colors.orange,
                    letterSpacing: 1,
                  ),
                ),
              ),
              Text(time, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 16),
          Text(unit, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 20, letterSpacing: -0.5)),
          const SizedBox(height: 8),
          Text(issue, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 15, height: 1.4, fontWeight: FontWeight.w500)),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isPending ? AppTheme.primary : AppTheme.textPrimary,
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text(isPending ? 'Mark In Progress' : 'Resolve'),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardSurface,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(LucideIcons.chevronRight, color: AppTheme.textPrimary, size: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToolItem(BuildContext context, {required IconData icon, required String title}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.12), width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.accent,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppTheme.primary, size: 20),
          ),
          const SizedBox(width: 20),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: -0.3)),
          const Spacer(),
          const Icon(LucideIcons.plus, color: AppTheme.textSecondary, size: 20),
        ],
      ),
    );
  }
}

class _PremiumStatsOverview extends StatelessWidget {
  const _PremiumStatsOverview();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      decoration: BoxDecoration(
        color: AppTheme.cardSurface,
        borderRadius: BorderRadius.circular(36),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatColumn('Pending', '08', AppTheme.error),
          Container(width: 1.5, height: 40, color: Colors.grey.withValues(alpha: 0.1)),
          _buildStatColumn('Active', '03', AppTheme.primary),
          Container(width: 1.5, height: 40, color: Colors.grey.withValues(alpha: 0.1)),
          _buildStatColumn('Unpaid', '12', AppTheme.textPrimary),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: color, letterSpacing: -1)),
        const SizedBox(height: 8),
        Text(label.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: AppTheme.textSecondary, letterSpacing: 1.5)),
      ],
    );
  }
}
