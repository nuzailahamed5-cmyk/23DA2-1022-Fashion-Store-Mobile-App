import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/vault_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: const VaultHeader(),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100), // Height of sticky header
            
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: DesignTokens.margin),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search curated grails...',
                    prefixIcon: const Icon(Icons.search, color: AppTheme.secondary),
                    suffixIcon: const Icon(Icons.tune, color: AppTheme.primaryContainer),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: DesignTokens.xl),
            
            // Banner
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: DesignTokens.margin),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: Container(
                  height: 220,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.black,
                  ),
                  child: Stack(
                    children: [
                      Opacity(
                        opacity: 0.6,
                        child: Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuDYbdBZM5gkTAivfdhwmAmogxPGfdyE9kq74LhWp4qopn_54ogzsEg44GpdBhfKc7sOkY6dFW9YEc9e2m-KJWzvQWBx2tZRZknObcDNEojG9_SllC9mY8J0SOnwLmvpnIkqKvPeRP4OJiOATkF0EYlLyI768Z89ARpl03F-7R_jFcwaksXgnZIT2njWa8ssrs8DUJiF207Z1Mr4rUx5QFS1S3YoGIXz-s7BcLdkJfNycQWo4sGEfobJ0SxAmWenSal9xN0qYbJRWRSv',
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [Colors.black, Colors.transparent],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(DesignTokens.lg),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryContainer,
                                borderRadius: BorderRadius.circular(9999),
                              ),
                              child: const Text(
                                'NEW DROPS',
                                style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 2),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'UP TO 50% OFF\nSEASONAL GRAILS',
                              style: theme.textTheme.displayLarge?.copyWith(color: Colors.white, fontSize: 24, height: 1.1),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.primaryContainer,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              ),
                              child: const Text('SHOP SALE'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: DesignTokens.xl),
            
            // Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: DesignTokens.margin),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Categories', style: theme.textTheme.displayMedium),
                  const Text('VIEW ALL', style: TextStyle(color: AppTheme.primaryContainer, fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: DesignTokens.lg),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: DesignTokens.margin),
              child: Row(
                children: [
                  Expanded(child: _CategoryItem(icon: Icons.straighten, label: 'Footwear', theme: theme)),
                  const SizedBox(width: DesignTokens.gutter),
                  Expanded(child: _CategoryItem(icon: Icons.checkroom, label: 'Apparel', theme: theme)),
                  const SizedBox(width: DesignTokens.gutter),
                  Expanded(child: _CategoryItem(icon: Icons.watch, label: 'Accessories', theme: theme)),
                ],
              ),
            ),
            
            const SizedBox(height: DesignTokens.xl),
            
            // Featured Products
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: DesignTokens.margin),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Featured Products', style: theme.textTheme.displayMedium),
                  const Row(
                    children: [
                      Icon(Icons.arrow_back, size: 20),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 20, color: AppTheme.primaryContainer),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: DesignTokens.lg),
            GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: DesignTokens.margin),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.6,
                crossAxisSpacing: DesignTokens.gutter,
                mainAxisSpacing: DesignTokens.lg,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                return const _ProductCard(index: 0);
              },
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final ThemeData theme;

  const _CategoryItem({required this.icon, required this.label, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(icon, size: 32, color: AppTheme.onSurface),
          ),
        ),
        const SizedBox(height: 8),
        Text(label.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  final int index;
  const _ProductCard({required this.index});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final products = [
      {'name': 'VALENCIA \'REIGN\'', 'type': 'Premium Leather', 'price': '10,599', 'image': AppTheme.productImage1},
      {'name': 'SILK MIDI DRESS', 'type': 'Summer Collection', 'price': '8,200', 'image': AppTheme.dressImage1},
      {'name': 'VAULT CORE HOODIE', 'type': 'Heavyweight Cotton', 'price': '4,500', 'image': AppTheme.hoodieImage1},
      {'name': 'AERO-X RUNNER', 'type': 'Reflective Series', 'price': '12,400', 'image': AppTheme.productImage3},
      {'name': 'CARGO UTILITY PANTS', 'type': 'Techwear', 'price': '6,800', 'image': 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?auto=format&fit=crop&q=80&w=800'},
      {'name': 'URBAN BOMBER', 'type': 'Satin Finish', 'price': '15,000', 'image': 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&q=80&w=800'},
      {'name': 'RETRO CHRONO WATCH', 'type': 'Limited Edition', 'price': '32,500', 'image': 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&q=80&w=800'},
      {'name': 'ONYX SUNGLASSES', 'type': 'UV Protection', 'price': '3,200', 'image': 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?auto=format&fit=crop&q=80&w=800'},
      {'name': 'FIELD BACKPACK', 'type': 'Water Resistant', 'price': '7,900', 'image': 'https://images.unsplash.com/photo-1553062407-98eeb94c6a62?auto=format&fit=crop&q=80&w=800'},
      {'name': 'ZEN OVERSIZE TEE', 'type': 'Organic Cotton', 'price': '2,800', 'image': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&q=80&w=800'},
      {'name': 'LUNAR SLIDE', 'type': 'Comfort Series', 'price': '1,500', 'image': 'https://images.unsplash.com/photo-1603808033192-082d6919d3e1?auto=format&fit=crop&q=80&w=800'},
      {'name': 'NIGHT-GAZER BEANIE', 'type': 'Soft Acrylic', 'price': '950', 'image': 'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?auto=format&fit=crop&q=80&w=800'},
    ];

    final product = products[index % products.length];
    
    return GestureDetector(
      onTap: () => context.push('/product-details'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.network(
                    product['image']!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.favorite_border, size: 18),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryContainer,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Text(
                      'Rs. ${product['price']}',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(product['name']!, style: theme.textTheme.labelLarge),
          Text(product['type']!, style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.secondary)),
        ],
      ),
    );
  }
}
