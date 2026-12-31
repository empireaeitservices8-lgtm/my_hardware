import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_bottom_nav_bar.dart';
import '../../core/widgets/hardware_illustrations.dart';
import '../../core/widgets/hardware_logo_badge.dart';
import '../../core/widgets/product_card.dart';
import '../../models/category_model.dart';
import '../../models/product_model.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/home_viewmodel.dart';
import '../cart/cart_view.dart';
import '../categories/categories_view.dart';
import '../orders/orders_view.dart';
import '../products/product_details_view.dart';
import '../products/product_listing_view.dart';
import '../profile/profile_view.dart';

/// Home Dashboard screen displaying header, promo banner, categories, and featured products.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();
    final cartCount = context.watch<CartViewModel>().totalQuantity;
    final cartViewModel = context.read<CartViewModel>();

    void openCart() {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const CartView()),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Top Espresso Brown Header
          _HomeHeader(
            location: viewModel.location,
            cartCount: cartCount,
            onCartTap: openCart,
            onSearchChanged: viewModel.setSearchQuery,
          ),

          // Scrollable Dashboard Content
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final horizontalPadding =
                    (constraints.maxWidth * 0.05).clamp(16.0, 24.0);

                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 18,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Promo Banner
                      const _PromoBanner(),

                      const SizedBox(height: 22),

                      // Shop by Categories
                      _SectionHeader(
                        title: 'Shop by Categories',
                        onSeeAll: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const CategoriesView(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                      _CategoriesGrid(
                        categories: viewModel.categories,
                        mapIllustration: mapHardwareIllustration,
                        onCategoryTap: (category) {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  ProductListingView(category: category),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 22),

                      // Featured Products
                      _SectionHeader(
                        title: 'Featured Products',
                        onSeeAll: () {},
                      ),
                      const SizedBox(height: 14),
                      _ProductPairRow(
                        products: viewModel.featuredProducts,
                        onToggleFavorite: viewModel.toggleFavorite,
                        onAddToCart: (p) => cartViewModel.addProduct(p),
                      ),

                      const SizedBox(height: 22),

                      // Best Sellers
                      _SectionHeader(
                        title: 'Best Sellers',
                        onSeeAll: () {},
                      ),
                      const SizedBox(height: 14),
                      _ProductPairRow(
                        products: viewModel.bestSellers,
                        onToggleFavorite: viewModel.toggleFavorite,
                        onAddToCart: (p) => cartViewModel.addProduct(p),
                      ),

                      const SizedBox(height: 22),

                      // New Arrivals
                      _SectionHeader(
                        title: 'New Arrivals',
                        onSeeAll: () {},
                      ),
                      const SizedBox(height: 14),
                      _ProductPairRow(
                        products: viewModel.newArrivals,
                        onToggleFavorite: viewModel.toggleFavorite,
                        onAddToCart: (p) => cartViewModel.addProduct(p),
                      ),

                      const SizedBox(height: 18),

                      // Special Offers Banner
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.lightAccent,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          'Special Offers: extra ₹100 off above ₹1,999',
                          style: GoogleFonts.poppins(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNavBar(
        selectedIndex: viewModel.selectedNavIndex,
        onTap: (index) {
          if (index == 1) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const CategoriesView(),
              ),
            );
          } else if (index == 2) {
            openCart();
          } else if (index == 3) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const OrdersView()),
            );
          } else if (index == 4) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ProfileView()),
            );
          } else {
            viewModel.setNavIndex(index);
          }
        },
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  final String location;
  final int cartCount;
  final VoidCallback onCartTap;
  final ValueChanged<String> onSearchChanged;

  const _HomeHeader({
    required this.location,
    required this.cartCount,
    required this.onCartTap,
    required this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Row(
              children: [
                const HardwareLogoBadge(size: 40, inverted: true),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MY HARDWARE',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.card,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            color: AppColors.secondary,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              location,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.card.withValues(alpha: 0.85),
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: AppColors.card,
                            size: 16,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    color: AppColors.card,
                    size: 24,
                  ),
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    IconButton(
                      onPressed: onCartTap,
                      icon: const Icon(
                        Icons.shopping_cart_outlined,
                        color: AppColors.card,
                        size: 24,
                      ),
                    ),
                    if (cartCount > 0)
                      Positioned(
                        right: 4,
                        top: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 1,
                          ),
                          decoration: const BoxDecoration(
                            color: AppColors.secondary,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 18,
                            minHeight: 18,
                          ),
                          child: Center(
                            child: Text(
                              '$cartCount',
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              height: 46,
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                onChanged: onSearchChanged,
                style: GoogleFonts.poppins(
                  fontSize: 13.5,
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Search for products, brands...',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 13.5,
                    color: AppColors.textSecondary,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppColors.textSecondary,
                    size: 22,
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  const _PromoBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.lightAccent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Monsoon repair sale',
                  style: GoogleFonts.poppins(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Up to 40% off',
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Pipes, taps and tools',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 34,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: AppColors.textPrimary,
                      elevation: 0,
                      minimumSize: Size.zero,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      textStyle: GoogleFonts.poppins(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: const Text('Shop now'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const SizedBox(
            width: 100,
            height: 100,
            child: HardwareIllustration(
              type: HardwareIllustrationType.drill,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onSeeAll;

  const _SectionHeader({
    required this.title,
    required this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: Text(
            'See all',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

class _CategoriesGrid extends StatelessWidget {
  final List<CategoryItem> categories;
  final HardwareIllustrationType Function(String) mapIllustration;
  final ValueChanged<CategoryItem> onCategoryTap;

  const _CategoriesGrid({
    required this.categories,
    required this.mapIllustration,
    required this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int row = 0; row < categories.length; row += 4) ...[
          if (row > 0) const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int col = 0; col < 4; col++) ...[
                if (col > 0) const SizedBox(width: 12),
                Expanded(
                  child: (row + col) < categories.length
                      ? _CategoryTile(
                          category: categories[row + col],
                          illustrationType: mapIllustration(
                            categories[row + col].iconType,
                          ),
                          onTap: () => onCategoryTap(categories[row + col]),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final CategoryItem category;
  final HardwareIllustrationType illustrationType;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.category,
    required this.illustrationType,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border, width: 1),
              ),
              child: HardwareIllustration(type: illustrationType),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            category.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductPairRow extends StatelessWidget {
  final List<ProductItem> products;
  final ValueChanged<String> onToggleFavorite;
  final ValueChanged<ProductItem> onAddToCart;

  const _ProductPairRow({
    required this.products,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < products.length; i++) ...[
          if (i > 0) const SizedBox(width: 12),
          Expanded(
            child: ProductCard(
              product: products[i],
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ProductDetailsView(product: products[i]),
                  ),
                );
              },
              onToggleFavorite: () => onToggleFavorite(products[i].id),
              onAddToCart: () => onAddToCart(products[i]),
            ),
          ),
        ],
      ],
    );
  }
}
