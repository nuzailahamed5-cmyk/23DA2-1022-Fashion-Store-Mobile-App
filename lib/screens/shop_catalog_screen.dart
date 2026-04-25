import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/vault_header.dart';

class ShopCatalogScreen extends StatelessWidget {
  const ShopCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: const VaultHeader(title: 'SHOP'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: DesignTokens.margin),
              child: Text('Curated Collection', style: theme.textTheme.displayLarge),
            ),
            const SizedBox(height: DesignTokens.lg),
            
            // Search & Filter
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: DesignTokens.margin),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: 'Search collection...',
                          prefixIcon: Icon(Icons.search),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.zinc950,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.tune, color: Colors.white),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: DesignTokens.xl),
            
            GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: DesignTokens.margin),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: DesignTokens.gutter,
                mainAxisSpacing: DesignTokens.lg,
              ),
              itemCount: 10,
              itemBuilder: (context, index) {
                return _ProductCard(index: index);
              },
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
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
      {'name': 'VALENCIA \'REIGN\'', 'brand': 'NIKE', 'price': '10,599', 'image': AppTheme.productImage1},
      {'name': 'SILK MIDI DRESS', 'brand': 'ZARA', 'price': '8,200', 'image': AppTheme.dressImage1},
      {'name': 'VAULT CORE HOODIE', 'brand': 'ADIDAS', 'price': '4,500', 'image': AppTheme.hoodieImage1},
      {'name': 'AERO-X RUNNER', 'brand': 'PUMA', 'price': '12,400', 'image': AppTheme.productImage3},
      {'name': 'CARGO PANTS', 'brand': 'THE NORTH FACE', 'price': '6,800', 'image': 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?auto=format&fit=crop&q=80&w=800'},
      {'name': 'URBAN BOMBER', 'brand': 'ALPHA INDUSTRIES', 'price': '15,000', 'image': 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&q=80&w=800'},
      {'name': 'RETRO WATCH', 'brand': 'CASIO', 'price': '32,500', 'image': 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&q=80&w=800'},
      {'name': 'ONYX GLASSES', 'brand': 'RAY-BAN', 'price': '3,200', 'image': 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?auto=format&fit=crop&q=80&w=800'},
      {'name': 'FIELD PACK', 'brand': 'HERSCHEL', 'price': '7,900', 'image': 'https://images.unsplash.com/photo-1553062407-98eeb94c6a62?auto=format&fit=crop&q=80&w=800'},
      {'name': 'ZEN TEE', 'brand': 'UNIQLO', 'price': '2,800', 'image': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&q=80&w=800'},
      {'name': 'LUNAR SLIDE', 'brand': 'BIRKENSTOCK', 'price': '1,500', 'image': 'https://images.unsplash.com/photo-1603808033192-082d6919d3e1?auto=format&fit=crop&q=80&w=800'},
      {'name': 'GAZER BEANIE', 'brand': 'CARHARTT', 'price': '950', 'image': 'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?auto=format&fit=crop&q=80&w=800'},
    ];

    final product = products[index % products.length];
    
    return GestureDetector(
      onTap: () => context.push('/product-details'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.network(
                product['image']!,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(product['brand']!, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.secondary, letterSpacing: 1)),
          Text(product['name']!, style: theme.textTheme.labelLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Text('Rs. ${product['price']}', style: theme.textTheme.labelLarge?.copyWith(color: AppTheme.primaryContainer)),
        ],
      ),
    );
  }
}
