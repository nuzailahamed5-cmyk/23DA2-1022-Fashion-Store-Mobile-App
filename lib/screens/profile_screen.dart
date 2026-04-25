import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/vault_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const VaultHeader(title: 'HYPEVAULT', showCart: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 120),
        child: Column(
          children: [
            // Hero Profile Section
            Padding(
              padding: const EdgeInsets.fromLTRB(
                DesignTokens.margin,
                DesignTokens.xl,
                DesignTokens.margin,
                DesignTokens.lg,
              ),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 128,
                        height: 128,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppTheme.primaryContainer,
                            width: 4,
                          ),
                        ),
                        child: const CircleAvatar(
                          backgroundImage: NetworkImage(AppTheme.profileImage),
                          backgroundColor: AppTheme.surfaceContainerHighest,
                        ),
                      ),
                      Positioned(
                        bottom: 4,
                        right: 4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppTheme.primaryContainer,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: Colors.black26, blurRadius: 10),
                            ],
                          ),
                          child: const Icon(
                            Icons.verified,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Nuzail',
                    style: theme.textTheme.displayLarge?.copyWith(fontSize: 32),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryContainer.withValues(
                            alpha: 0.1,
                          ),
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: const Text(
                          'Platinum Tier',
                          style: TextStyle(
                            color: AppTheme.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Collector #8492',
                        style: TextStyle(
                          color: AppTheme.secondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Stats Bento Grid
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignTokens.margin,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: 'VAULT VALUE',
                      value: 'Rs. 1,245,000',
                      backgroundColor: AppTheme.surfaceContainerHighest,
                      textColor: AppTheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: DesignTokens.gutter),
                  Expanded(
                    child: _StatCard(
                      label: 'DROPS WON',
                      value: '14',
                      backgroundColor: AppTheme.zinc950,
                      textColor: Colors.white,
                      valueColor: AppTheme.primaryContainer,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: DesignTokens.xl),

            // Navigation Links
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignTokens.margin,
              ),
              child: Column(
                children: [
                  _ProfileLink(
                    icon: Icons.inventory_2_outlined,
                    title: 'My Orders',
                    subtitle: 'Track your latest grails',
                    onTap: () => context.push('/my-orders'),
                  ),
                  _ProfileLink(
                    icon: Icons.payments_outlined,
                    title: 'Payment Methods',
                    subtitle: 'Manage wallets and cards',
                    onTap: () {},
                  ),
                  _ProfileLink(
                    icon: Icons.local_shipping_outlined,
                    title: 'Shipping Addresses',
                    subtitle: '2 active delivery points',
                    onTap: () {},
                  ),
                  _ProfileLink(
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    subtitle: 'Security, Notifications & Privacy',
                    onTap: () {},
                  ),
                ],
              ),
            ),

            // Logout Button
            Padding(
              padding: const EdgeInsets.all(DesignTokens.margin),
              child: OutlinedButton(
                onPressed: () => context.go('/sign-in'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  side: BorderSide(
                    color: AppTheme.onSurface.withValues(alpha: 0.1),
                    width: 2,
                  ),
                  shape: const StadiumBorder(),
                  foregroundColor: AppTheme.error,
                ),
                child: const Text(
                  'Sign Out',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color backgroundColor;
  final Color textColor;
  final Color? valueColor;

  const _StatCard({
    required this.label,
    required this.value,
    required this.backgroundColor,
    required this.textColor,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: textColor.withValues(alpha: 0.6),
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? textColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileLink extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ProfileLink({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.surfaceContainerLow),
        boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 10)],
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppTheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppTheme.primary, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: AppTheme.secondary, fontSize: 12),
        ),
        trailing: const Icon(Icons.chevron_right, color: AppTheme.secondary),
      ),
    );
  }
}
