import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/vault_header.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: const VaultHeader(title: 'CHECKOUT', showCart: false, showBack: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DesignTokens.margin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Shipping Address', style: theme.textTheme.displaySmall),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Full Name',
                prefixIcon: Icon(Icons.person_outlined),
              ),
            ),
            const SizedBox(height: 12),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Address Line 1',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
            
            const SizedBox(height: DesignTokens.xl),
            Text('Payment Method', style: theme.textTheme.displaySmall),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppTheme.primaryContainer, width: 2),
              ),
              child: Row(
                children: [
                  const Icon(Icons.credit_card, color: AppTheme.primaryContainer),
                  const SizedBox(width: 16),
                  const Expanded(child: Text('Credit / Debit Card', style: TextStyle(fontWeight: FontWeight.bold))),
                  const Icon(Icons.check_circle, color: AppTheme.primaryContainer),
                ],
              ),
            ),
            
            const SizedBox(height: DesignTokens.xl),
            Text('Order Summary', style: theme.textTheme.displaySmall),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(DesignTokens.lg),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Subtotal'),
                        Text('Rs. 15,099', style: theme.textTheme.labelLarge),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Shipping'),
                        Text('Rs. 500', style: theme.textTheme.labelLarge),
                      ],
                    ),
                    const Divider(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total', style: theme.textTheme.displaySmall),
                        Text('Rs. 15,599', style: theme.textTheme.displaySmall?.copyWith(color: AppTheme.primaryContainer)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.go('/order-confirmation'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.zinc950,
                minimumSize: const Size(double.infinity, 64),
              ),
              child: const Text('PAY NOW'),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
