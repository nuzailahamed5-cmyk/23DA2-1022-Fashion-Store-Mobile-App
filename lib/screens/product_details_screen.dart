import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/vault_header.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const VaultHeader(showCart: true, showBack: true),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero Product Image
                Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: Container(
                        color: AppTheme.surfaceContainerHighest,
                        child: Image.network(
                          AppTheme.productImage1,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 100, // Adjusted for header
                      right: DesignTokens.margin,
                      child: Column(
                        children: [
                          _FloatingActionButton(icon: Icons.favorite_border),
                          const SizedBox(height: 8),
                          _FloatingActionButton(icon: Icons.share_outlined),
                        ],
                      ),
                    ),
                    // Pagination Indicator
                    Positioned(
                      bottom: 40,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(width: 32, height: 4, decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(2))),
                          const SizedBox(width: 8),
                          Container(width: 16, height: 4, decoration: BoxDecoration(color: Colors.grey.withOpacity(0.5), borderRadius: BorderRadius.circular(2))),
                          const SizedBox(width: 8),
                          Container(width: 16, height: 4, decoration: BoxDecoration(color: Colors.grey.withOpacity(0.5), borderRadius: BorderRadius.circular(2))),
                        ],
                      ),
                    ),
                  ],
                ),
                
                // Product Info Card
                Transform.translate(
                  offset: const Offset(0, -32),
                  child: Container(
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
                    padding: const EdgeInsets.all(DesignTokens.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryContainer.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(9999),
                                  ),
                                  child: const Text('LIMITED RELEASE', style: TextStyle(color: AppTheme.primaryContainer, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                                ),
                                const SizedBox(height: 8),
                                Text('VALENCIA \'REIGN\'', style: theme.textTheme.displayLarge),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('Rs. 10,599', style: theme.textTheme.displayMedium?.copyWith(color: AppTheme.primaryContainer)),
                                Row(
                                  children: [
                                    const Icon(Icons.star, color: Colors.amber, size: 16),
                                    const SizedBox(width: 4),
                                    Text('4.9', style: theme.textTheme.labelLarge),
                                    Text(' (1.2k)', style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: DesignTokens.lg),
                          child: Divider(color: Color(0xFFF3F0EF)),
                        ),
                        
                        // Color Selector
                        Text('SELECT COLORWAY', style: theme.textTheme.labelLarge?.copyWith(letterSpacing: 1.5)),
                        const SizedBox(height: DesignTokens.md),
                        Row(
                          children: [
                            _ColorChip(color: Colors.orange, isSelected: true),
                            const SizedBox(width: 16),
                            _ColorChip(color: Colors.white, isSelected: false),
                            const SizedBox(width: 16),
                            _ColorChip(color: Colors.black, isSelected: false),
                          ],
                        ),
                        
                        const SizedBox(height: DesignTokens.xl),
                        
                        // Size Selector
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('SELECT SIZE', style: theme.textTheme.labelLarge?.copyWith(letterSpacing: 1.5)),
                            TextButton(onPressed: () {}, child: const Text('Size Guide', style: TextStyle(color: AppTheme.primaryContainer, decoration: TextDecoration.underline))),
                          ],
                        ),
                        const SizedBox(height: DesignTokens.md),
                        GridView.count(
                          crossAxisCount: 4,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                          childAspectRatio: 2,
                          children: [
                            _SizeChip(label: 'US 8', isSelected: false),
                            _SizeChip(label: 'US 9', isSelected: false),
                            _SizeChip(label: 'US 10', isSelected: true),
                            _SizeChip(label: 'US 11', isSelected: false),
                            _SizeChip(label: 'US 12', isSelected: false),
                          ],
                        ),
                        
                        const SizedBox(height: DesignTokens.xl),
                        
                        // Description
                        Text('THE CONCEPT', style: theme.textTheme.labelLarge?.copyWith(letterSpacing: 1.5)),
                        const SizedBox(height: 8),
                        Text(
                          'Engineered for the urban explorer, the \'Vault-X\' silhouette redefines athletic aesthetics with a focus on breathable technical meshes and responsive cushioning.',
                          style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.secondary, height: 1.5),
                        ),
                        
                        const SizedBox(height: DesignTokens.xl),
                        
                        // Tech Specs
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _TechSpec(icon: Icons.bolt, label: 'ENERGY RETURN'),
                              const SizedBox(width: 16),
                              _TechSpec(icon: Icons.air, label: 'BREATHABLE'),
                              const SizedBox(width: 16),
                              _TechSpec(icon: Icons.eco, label: 'VEGAN LEATHER'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Bottom Action Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  color: Colors.white.withOpacity(0.8),
                  padding: const EdgeInsets.fromLTRB(DesignTokens.margin, 16, DesignTokens.margin, 32),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: const Icon(Icons.chat_bubble_outline),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => context.push('/cart'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primaryContainer,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 56),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)),
                            elevation: 10,
                            shadowColor: AppTheme.primaryContainer.withValues(alpha: 0.3),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.shopping_cart_outlined),
                              SizedBox(width: 8),
                              Text('ADD TO CART'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingActionButton extends StatelessWidget {
  final IconData icon;
  const _FloatingActionButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        shape: BoxShape.circle,
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: Icon(icon, size: 24),
    );
  }
}

class _ColorChip extends StatelessWidget {
  final Color color;
  final bool isSelected;
  const _ColorChip({required this.color, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [
          if (isSelected) const BoxShadow(color: AppTheme.primaryContainer, spreadRadius: 2),
          if (!isSelected) BoxShadow(color: Colors.grey[300]!, spreadRadius: 1),
        ],
      ),
    );
  }
}

class _SizeChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  const _SizeChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.zinc950 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSelected ? AppTheme.zinc950 : Colors.grey[300]!),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : AppTheme.onSurface,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _TechSpec extends StatelessWidget {
  final IconData icon;
  final String label;
  const _TechSpec({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppTheme.primaryContainer),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
        ],
      ),
    );
  }
}
