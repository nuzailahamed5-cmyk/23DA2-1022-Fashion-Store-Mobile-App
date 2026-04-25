import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/vault_header.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const VaultHeader(
        title: 'HYPEVAULT',
        showCart: true,
        showBack: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(
                DesignTokens.margin,
                DesignTokens.xl,
                DesignTokens.margin,
                DesignTokens.xl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Order History', style: theme.textTheme.displayLarge),
                  const SizedBox(height: 8),
                  Text(
                    'Manage your curated collection and track upcoming drops.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.secondary,
                    ),
                  ),
                ],
              ),
            ),

            // Filter Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: DesignTokens.margin,
              ),
              child: Row(
                children: [
                  _FilterChip(label: 'All Orders', isSelected: true),
                  _FilterChip(label: 'In Transit', isSelected: false),
                  _FilterChip(label: 'Delivered', isSelected: false),
                  _FilterChip(label: 'Cancelled', isSelected: false),
                ],
              ),
            ),

            const SizedBox(height: DesignTokens.lg),

            // Orders List
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: DesignTokens.margin,
              ),
              children: [
                _OrderCard(
                  orderId: 'HV-88291',
                  date: 'Oct 24, 2023',
                  status: 'Processing',
                  statusColor: AppTheme.primaryContainer,
                  productName: 'AIR MAX \'90 RE-GRAINED',
                  productDetails: 'Size: US 10.5 • Color: Obsidian/Volt',
                  price: 'Rs. 24,500',
                  imageUrl: AppTheme.productImage1,
                ),
                _OrderCard(
                  orderId: 'HV-88104',
                  date: 'Oct 12, 2023',
                  status: 'Delivered',
                  statusColor: AppTheme.secondary,
                  productName: 'ARCHIVE OVERSIZE HOODIE',
                  productDetails: 'Size: XL • Color: Midnight Black',
                  price: 'Rs. 18,000',
                  imageUrl: AppTheme.hoodieImage1,
                ),
              ],
            ),

            const SizedBox(height: DesignTokens.xl),

            // Help Section Bento Grid
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: DesignTokens.margin,
              ),
              child: Column(
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppTheme.zinc950,
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Need help with an order?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Our concierge is available 24/7 for our verified collectors.',
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.primaryContainer,
                                foregroundColor: Colors.white,
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('Contact Support'),
                                  SizedBox(width: 8),
                                  Icon(Icons.arrow_forward, size: 16),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFDBCC), // primary-fixed
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: const Color(0xFFE2BFB0)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.verified, color: AppTheme.primary, size: 40),
                        SizedBox(height: 16),
                        Text(
                          'Platinum Status',
                          style: TextStyle(
                            color: Color(0xFF351000),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'You\'ve unlocked free express shipping on all future drops.',
                          style: TextStyle(
                            color: Color(0xFF7A3000),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _FilterChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label),
        backgroundColor: isSelected ? AppTheme.zinc950 : Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : AppTheme.onSurface,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: StadiumBorder(
          side: isSelected
              ? BorderSide.none
              : const BorderSide(color: Color(0xFFE5E2E1)),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final String orderId;
  final String date;
  final String status;
  final Color statusColor;
  final String productName;
  final String productDetails;
  final String price;
  final String imageUrl;

  const _OrderCard({
    required this.orderId,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.productName,
    required this.productDetails,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E2E1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order #$orderId'.toUpperCase(),
                    style: const TextStyle(
                      color: AppTheme.secondary,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Text(
                  status.toUpperCase(),
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imageUrl,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      productDetails,
                      style: const TextStyle(
                        color: AppTheme.secondary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      price,
                      style: const TextStyle(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppTheme.secondary),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '1 Item',
                style: TextStyle(color: AppTheme.secondary, fontSize: 14),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Track Shipment',
                  style: TextStyle(
                    color: AppTheme.onSurface,
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
