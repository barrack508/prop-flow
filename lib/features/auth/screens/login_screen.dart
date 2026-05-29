import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:propflow_mobile/core/theme/app_theme.dart';
import 'package:propflow_mobile/features/tenant/screens/tenant_home.dart';
import 'package:propflow_mobile/features/caretaker/screens/caretaker_dashboard.dart';
import 'package:propflow_mobile/features/landlord/screens/landlord_dashboard.dart';
import 'package:propflow_mobile/core/widgets/animated_fade_in.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),
              
              ...[
                const _PremiumLogo(),
                const SizedBox(height: 32),
                Text('Welcome to\nPropFlow', 
                  style: Theme.of(context).textTheme.displayLarge),
                const SizedBox(height: 16),
                Text('Enter your credentials to manage your property effortlessly', 
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.textSecondary, height: 1.5)),
                const SizedBox(height: 56),
                
                // Phone Input
                Text('Phone Number', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  decoration: const InputDecoration(
                    hintText: '+254 XXX XXX XXX',
                    prefixIcon: Icon(LucideIcons.smartphone, color: AppTheme.primary, size: 20),
                  ),
                ),
                const SizedBox(height: 28),
                
                // Password Input
                Text('Password', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  decoration: const InputDecoration(
                    hintText: '••••••••',
                    prefixIcon: Icon(LucideIcons.lock, color: AppTheme.primary, size: 20),
                  ),
                ),
                const SizedBox(height: 48),
                
                // Login Buttons
                Center(
                  child: Text('EXPLORE AS', 
                    style: TextStyle(
                      color: AppTheme.textSecondary, 
                      fontSize: 11, 
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2
                    )
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const TenantHomeScreen()));
                  },
                  child: const Text('Tenant'),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const CaretakerDashboard()));
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 58),
                          side: BorderSide(color: Colors.grey.withValues(alpha: 0.15), width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        ),
                        child: const Text('Caretaker', style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w800)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const LandlordDashboard()));
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 58),
                          side: const BorderSide(color: AppTheme.primary, width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        ),
                        child: const Text('Landlord', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w800)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                Center(
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Forgot Password?', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                  ),
                ),
              ].animateStaggered(),
            ],
          ),
        ),
      ),
    );
  }
}

class _PremiumLogo extends StatelessWidget {
  const _PremiumLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.accent,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const Icon(LucideIcons.home, color: AppTheme.primary, size: 36),
    );
  }
}
