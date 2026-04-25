import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/vault_header.dart';

class ShoppingCartScreen extends StatelessWidget {
  const ShoppingCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: const VaultHeader(title: 'HYPEVAULT', showCart: false, showBack: true),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(DesignTokens.margin),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text('Your Cart', style: theme.textTheme.displayLarge),
                    const SizedBox(width: 8),
                    Text('3 ITEMS', style: theme.textTheme.labelLarge?.copyWith(color: AppTheme.secondary)),
                  ],
                ),
                const SizedBox(height: DesignTokens.xl),
                _CartItem(
                  theme: theme,
                  title: 'AURA HIGH-01',
                  subtitle: 'White / Neon Orange • Size 10',
                  price: 'Rs. 10,599',
                  imageUrl: AppTheme.productImage1,
                ),
                const SizedBox(height: DesignTokens.lg),
                _CartItem(
                  theme: theme,
                  title: 'VAULT CORE HOODIE',
                  subtitle: 'Black / Orange • Size L',
                  price: 'Rs. 4,500',
                  imageUrl: AppTheme.productImage2,
                ),
              ],
            ),
          ),
          
          // Summary Section
          Container(
            padding: const EdgeInsets.fromLTRB(DesignTokens.margin, 24, DesignTokens.margin, 40),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 40,
                  offset: Offset(0, -10),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Subtotal', style: theme.textTheme.bodyLarge),
                    Text('Rs. 15,099', style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Shipping', style: theme.textTheme.bodyLarge),
                    Text('Calculated at checkout', style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.secondary)),
                  ],
                ),
                const Divider(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total', style: theme.textTheme.displayMedium),
                    Text('Rs. 15,099', style: theme.textTheme.displayMedium?.copyWith(color: AppTheme.primaryContainer)),
                  ],
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => context.push('/checkout'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.zinc950,
                    minimumSize: const Size(double.infinity, 56),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('PROCEED TO CHECKOUT'),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CartItem extends StatelessWidget {
  final ThemeData theme;
  final String title;
  final String subtitle;
  final String price;
  final String imageUrl;

  const _CartItem({
    required this.theme,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DesignTokens.md),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(DesignTokens.radiusXL),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 40,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 100,
            decoration: BoxDecoration(
              color: AppTheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(imageUrl, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: theme.textTheme.labelLarge),
                    const Icon(Icons.delete_outline, color: AppTheme.secondary, size: 20),
                  ],
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: AppTheme.secondary)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(price, style: theme.textTheme.labelLarge?.copyWith(color: AppTheme.primaryContainer)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.remove, size: 14),
                          SizedBox(width: 12),
                          Text('1', style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(width: 12),
                          Icon(Icons.add, size: 14),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
