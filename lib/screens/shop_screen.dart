import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  int _selectedCategory = 0;
  int _coins = 1240;
  final List<String> _categories = ['Hammasi', 'Abonement', 'Jihozlar', 'Kiyim', 'Aksessuarlar'];

  final List<_Product> _products = [
    _Product(
      id: 1,
      title: 'Sport Zali Abonement',
      subtitle: '1 oylik cheksiz kirish',
      detail: 'Barcha zallar, havza va sauna kirish huquqi. Ertalab 6:00 dan kechki 22:00 gacha ochiq.',
      price: 500,
      originalPrice: 800,
      imageUrl: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=400&q=80',
      category: 'Abonement',
      badge: 'Mashhur',
      rating: 4.8,
      sold: 1240,
    ),
    _Product(
      id: 2,
      title: 'Yoga To\'plami',
      subtitle: 'Mat + blok + kamar + to\'r',
      detail: 'Yuqori sifatli rezina mat (6mm), 2 ta blok, elastik kamar. Boshlang\'ichlar uchun ideal to\'plam.',
      price: 320,
      originalPrice: null,
      imageUrl: 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=400&q=80',
      category: 'Jihozlar',
      badge: null,
      rating: 4.6,
      sold: 580,
    ),
    _Product(
      id: 3,
      title: 'Sport Quloqchinlar',
      subtitle: 'Simsiz • IPX5 suv o\'tkazmaydigan',
      detail: 'Bluetooth 5.3, 8 soat batareya, quloq ichiga mos keluvchi dizayn. Yugurish va mashq uchun ideal.',
      price: 680,
      originalPrice: 900,
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400&q=80',
      category: 'Aksessuarlar',
      badge: 'Yangi',
      rating: 4.7,
      sold: 320,
    ),
    _Product(
      id: 4,
      title: 'Aqlli Soat Pro',
      subtitle: 'GPS + yurak urishi + SpO2',
      detail: '7 kun batareya, 50m suv o\'tkazmaydigan, 100+ sport rejimi, uyqu monitoringi, UniSport bilan sinxron.',
      price: 1200,
      originalPrice: null,
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400&q=80',
      category: 'Aksessuarlar',
      badge: 'Premium',
      rating: 4.9,
      sold: 210,
    ),
    _Product(
      id: 5,
      title: 'Sport Forma To\'plami',
      subtitle: 'Futbolka + shorty • Tez quriydi',
      detail: '92% poliyester, 8% elastan. Harorat boshqaruvchi material, choklar silliq. S-XXL o\'lchamlar.',
      price: 250,
      originalPrice: 350,
      imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&q=80',
      category: 'Kiyim',
      badge: null,
      rating: 4.4,
      sold: 870,
    ),
    _Product(
      id: 6,
      title: 'Protein (Shokolad)',
      subtitle: '30 porsiya • 25g oqsil/porsiya',
      detail: 'Whey protein izolyat. Qo\'shimcha shakar yo\'q. GMO-free. Laktoza chidamsizlar uchun ham mos.',
      price: 420,
      originalPrice: 500,
      imageUrl: 'https://images.unsplash.com/photo-1593095948071-474c5cc2989d?w=400&q=80',
      category: 'Jihozlar',
      badge: 'Chegirma',
      rating: 4.5,
      sold: 430,
    ),
    _Product(
      id: 7,
      title: '3 Oylik VIP Abonement',
      subtitle: 'Barcha xizmatlar + shaxsiy murabbiy',
      detail: 'Oyiga 4 marta shaxsiy mashg\'ulot, ovqatlanish rejasi, haftalik baholash. Eng to\'liq paket.',
      price: 1100,
      originalPrice: 1800,
      imageUrl: 'https://images.unsplash.com/photo-1571902943202-507ec2618e8f?w=400&q=80',
      category: 'Abonement',
      badge: 'Top',
      rating: 5.0,
      sold: 98,
    ),
    _Product(
      id: 8,
      title: 'Sport Sumkasi',
      subtitle: '35L • Suv o\'tkazmaydigan',
      detail: 'Alohida poyabzal bo\'limi, quruq/ho\'l ajratish, laptop cho\'ntagi. Reflektiv detallar xavfsizlik uchun.',
      price: 280,
      originalPrice: null,
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&q=80',
      category: 'Aksessuarlar',
      badge: null,
      rating: 4.3,
      sold: 340,
    ),
  ];

  List<_Product> get _filtered {
    if (_selectedCategory == 0) return _products;
    final cat = _categories[_selectedCategory];
    return _products.where((p) => p.category == cat).toList();
  }

  void _openProduct(_Product product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ProductDetail(product: product, coins: _coins, onBuy: () {
        if (_coins >= product.price) {
          setState(() => _coins -= product.price);
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Row(children: [
              const Icon(Icons.check_circle_rounded, color: Colors.black),
              const SizedBox(width: 8),
              Text('${product.title} sotib olindi!'),
            ]),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: const Text('UniCoin yetarli emas!'),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ));
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Do\'kon', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            Text('UniCoin bilan xarid qiling', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.gold.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.gold.withOpacity(0.4)),
            ),
            child: Row(children: [
              const Icon(Icons.monetization_on_rounded, color: AppColors.gold, size: 18),
              const SizedBox(width: 6),
              Text('$_coins', style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w800, fontSize: 15)),
            ]),
          ),
        ],
      ),
      body: Column(
        children: [
          // Category filter
          SizedBox(
            height: 52,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _categories.length,
              itemBuilder: (_, i) => GestureDetector(
                onTap: () => setState(() => _selectedCategory = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: _selectedCategory == i ? AppColors.primary : AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _selectedCategory == i ? AppColors.primary : AppColors.divider),
                  ),
                  child: Text(_categories[i], style: TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600,
                    color: _selectedCategory == i ? Colors.black : AppColors.onSurface,
                  )),
                ),
              ),
            ),
          ),
          // Products grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.68,
              ),
              itemCount: _filtered.length,
              itemBuilder: (_, i) => _ProductCard(product: _filtered[i], onTap: () => _openProduct(_filtered[i])),
            ),
          ),
        ],
      ),
    );
  }
}

class _Product {
  final int id;
  final String title, subtitle, detail, category;
  final String imageUrl;
  final int price;
  final int? originalPrice;
  final String? badge;
  final double rating;
  final int sold;

  const _Product({
    required this.id, required this.title, required this.subtitle,
    required this.detail, required this.price, required this.imageUrl,
    required this.category, required this.rating, required this.sold,
    this.originalPrice, this.badge,
  });
}

class _ProductCard extends StatelessWidget {
  final _Product product;
  final VoidCallback onTap;
  const _ProductCard({required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    product.imageUrl,
                    height: 130,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (_, child, prog) => prog == null ? child
                        : Container(height: 130, color: AppColors.surfaceVariant,
                            child: const Center(child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary))),
                    errorBuilder: (_, __, ___) => Container(height: 130, color: AppColors.surfaceVariant,
                        child: const Icon(Icons.image_outlined, color: AppColors.onSurfaceMuted, size: 40)),
                  ),
                ),
                if (product.badge != null)
                  Positioned(
                    top: 8, left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: _badgeColor(product.badge!), borderRadius: BorderRadius.circular(20)),
                      child: Text(product.badge!, style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w700)),
                    ),
                  ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.onSurface), maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 3),
                    Text(product.subtitle, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceMuted), maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.star_rounded, size: 13, color: AppColors.gold),
                      const SizedBox(width: 3),
                      Text('${product.rating}', style: const TextStyle(fontSize: 11, color: AppColors.onSurface, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 4),
                      Text('(${product.sold})', style: const TextStyle(fontSize: 10, color: AppColors.onSurfaceMuted)),
                    ]),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (product.originalPrice != null)
                              Text('${product.originalPrice} 🪙', style: const TextStyle(fontSize: 10, color: AppColors.onSurfaceMuted, decoration: TextDecoration.lineThrough)),
                            Row(children: [
                              const Icon(Icons.monetization_on_rounded, size: 13, color: AppColors.gold),
                              const SizedBox(width: 2),
                              Text('${product.price}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.gold)),
                            ]),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                          child: const Icon(Icons.shopping_bag_outlined, color: AppColors.primary, size: 16),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _badgeColor(String badge) {
    switch (badge) {
      case 'Mashhur': return const Color(0xFF22C55E);
      case 'Yangi': return const Color(0xFF58A6FF);
      case 'Premium': return const Color(0xFF9333EA);
      case 'Chegirma': return const Color(0xFFEF4444);
      case 'Top': return const Color(0xFFF59E0B);
      default: return AppColors.primary;
    }
  }
}

class _ProductDetail extends StatelessWidget {
  final _Product product;
  final int coins;
  final VoidCallback onBuy;

  const _ProductDetail({required this.product, required this.coins, required this.onBuy});

  @override
  Widget build(BuildContext context) {
    final canAfford = coins >= product.price;
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle
          Container(margin: const EdgeInsets.symmetric(vertical: 12), width: 40, height: 4,
              decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2))),
          // Image
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Image.network(
                        product.imageUrl,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        loadingBuilder: (_, child, prog) => prog == null ? child
                            : Container(height: 220, color: AppColors.surfaceVariant,
                                child: const Center(child: CircularProgressIndicator(color: AppColors.primary))),
                        errorBuilder: (_, __, ___) => Container(height: 220, color: AppColors.surfaceVariant,
                            child: const Icon(Icons.image_outlined, color: AppColors.onSurfaceMuted, size: 60)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (product.badge != null)
                          Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                            child: Text(product.badge!, style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600)),
                          ),
                        Text(product.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.onSurface)),
                        const SizedBox(height: 4),
                        Text(product.subtitle, style: const TextStyle(fontSize: 14, color: AppColors.onSurfaceMuted)),
                        const SizedBox(height: 12),
                        Row(children: [
                          const Icon(Icons.star_rounded, size: 16, color: AppColors.gold),
                          const SizedBox(width: 4),
                          Text('${product.rating}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                          const SizedBox(width: 6),
                          Text('• ${product.sold} ta sotilgan', style: const TextStyle(fontSize: 13, color: AppColors.onSurfaceMuted)),
                        ]),
                        const SizedBox(height: 20),
                        const Text('Tavsif', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                        const SizedBox(height: 8),
                        Text(product.detail, style: const TextStyle(fontSize: 14, color: AppColors.onSurfaceMuted, height: 1.6)),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: canAfford ? AppColors.primary.withOpacity(0.08) : AppColors.error.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: canAfford ? AppColors.primary.withOpacity(0.3) : AppColors.error.withOpacity(0.3)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text('Sizning balansingiz', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
                                Row(children: [
                                  const Icon(Icons.monetization_on_rounded, size: 16, color: AppColors.gold),
                                  const SizedBox(width: 4),
                                  Text('$coins coin', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.gold)),
                                ]),
                              ]),
                              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                Text('Narx', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
                                Row(children: [
                                  const Icon(Icons.monetization_on_rounded, size: 16, color: AppColors.gold),
                                  const SizedBox(width: 4),
                                  Text('${product.price} coin', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.gold)),
                                ]),
                              ]),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Buy button
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: ElevatedButton(
              onPressed: canAfford ? onBuy : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: canAfford ? AppColors.primary : AppColors.surfaceVariant,
                foregroundColor: canAfford ? Colors.black : AppColors.onSurfaceMuted,
                minimumSize: const Size(double.infinity, 52),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(
                canAfford ? 'Sotib olish — ${product.price} coin' : 'Coin yetarli emas',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
