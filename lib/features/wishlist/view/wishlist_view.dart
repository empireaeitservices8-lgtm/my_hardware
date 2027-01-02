import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/product_card.dart';
import '../../../utils/app_build_methods.dart';
import '../../cart/view_model/cart_viewmodel.dart';
import '../../main_shell/view_model/main_shell_viewmodel.dart';
import '../../products/view/product_details_view.dart';
import '../view_model/wishlist_viewmodel.dart';

/// Wishlist screen showing saved products in a 2-column grid with quick
/// heart removal and Add to Cart actions.
class WishlistView extends StatelessWidget {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<WishlistViewModel>();
    final items = viewModel.items;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.card,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.card,
            size: 20,
          ),
        ),
        title: Text(
          'Wishlist (${items.length})',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.card,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.read<MainShellViewModel>().setTab(2);
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: AppColors.card,
              size: 23,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding =
              (constraints.maxWidth * 0.045).clamp(14.0, 22.0);

          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 76,
                      height: 76,
                      decoration: const BoxDecoration(
                        color: AppColors.lightAccent,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite_border_rounded,
                        size: 34,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Your wishlist is empty',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Save hardware items you love to easily find and add them to cart later.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final rows = <Widget>[];
          for (int i = 0; i < items.length; i += 2) {
            final leftProduct = items[i];
            final rightProduct = i + 1 < items.length ? items[i + 1] : null;

            rows.add(
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ProductCard(
                        product: leftProduct,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  ProductDetailsView(product: leftProduct),
                            ),
                          );
                        },
                        onToggleFavorite: () {
                          viewModel.removeItem(leftProduct.id);
                          showToast('Removed from wishlist.');
                        },
                        onAddToCart: () {
                          context.read<CartViewModel>().addProduct(leftProduct);
                          showToast('${leftProduct.name} added to cart.');
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: rightProduct == null
                          ? const SizedBox.shrink()
                          : ProductCard(
                              product: rightProduct,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => ProductDetailsView(
                                      product: rightProduct,
                                    ),
                                  ),
                                );
                              },
                              onToggleFavorite: () {
                                viewModel.removeItem(rightProduct.id);
                                showToast('Removed from wishlist.');
                              },
                              onAddToCart: () {
                                context
                                    .read<CartViewModel>()
                                    .addProduct(rightProduct);
                                showToast('${rightProduct.name} added to cart.');
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          }

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              16,
              horizontalPadding,
              24,
            ),
            child: Column(
              children: [
                ...rows,
                const SizedBox(height: 10),
                Text(
                  'Tap a heart to remove an item.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
