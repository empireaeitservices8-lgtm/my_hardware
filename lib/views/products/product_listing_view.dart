import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_bottom_nav_bar.dart';
import '../../core/widgets/product_card.dart';
import '../../models/category_model.dart';
import '../../viewmodels/cart_viewmodel.dart';
import '../../viewmodels/product_listing_viewmodel.dart';
import '../cart/cart_view.dart';
import '../orders/orders_view.dart';
import '../profile/profile_view.dart';
import 'product_details_view.dart';

/// Product listing screen displaying category products with Filter and Sort controls.
class ProductListingView extends StatefulWidget {
  final CategoryItem category;

  const ProductListingView({
    super.key,
    required this.category,
  });

  @override
  State<ProductListingView> createState() => _ProductListingViewState();
}

class _ProductListingViewState extends State<ProductListingView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ProductListingViewModel>().loadCategory(widget.category);
    });
  }

  Future<void> _showSortSheet(
    BuildContext context,
    ProductListingViewModel viewModel,
  ) async {
    final selected = await showModalBottomSheet<ProductSortOption>(
      context: context,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Sort by',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                ...ProductSortOption.values.map((option) {
                  final isSelected = viewModel.sortOption == option;
                  return ListTile(
                    title: Text(
                      option.label,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    trailing: isSelected
                        ? const Icon(Icons.check, color: AppColors.primary)
                        : null,
                    onTap: () => Navigator.of(sheetContext).pop(option),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );

    if (selected != null) {
      viewModel.setSortOption(selected);
    }
  }

  Future<void> _showFilterSheet(
    BuildContext context,
    ProductListingViewModel viewModel,
  ) async {
    String? tempBrand = viewModel.selectedBrand;
    int tempMinDiscount = viewModel.minDiscountPercent;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Filter Products',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            viewModel.clearFilters();
                            Navigator.of(sheetContext).pop();
                          },
                          child: const Text('Clear all'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Brand',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: viewModel.availableBrands.map((brand) {
                        final selected = tempBrand == brand;
                        return ChoiceChip(
                          label: Text(brand),
                          selected: selected,
                          selectedColor: AppColors.secondary,
                          backgroundColor: AppColors.background,
                          labelStyle: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                          onSelected: (value) {
                            setSheetState(() {
                              tempBrand = value ? brand : null;
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Minimum Discount',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [0, 15, 20, 25].map((discount) {
                        final selected = tempMinDiscount == discount;
                        return ChoiceChip(
                          label: Text(
                            discount == 0 ? 'Any' : '$discount%+ off',
                          ),
                          selected: selected,
                          selectedColor: AppColors.secondary,
                          backgroundColor: AppColors.background,
                          labelStyle: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                          onSelected: (_) {
                            setSheetState(() {
                              tempMinDiscount = discount;
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          viewModel.applyFilters(
                            brand: tempBrand,
                            minDiscount: tempMinDiscount,
                          );
                          Navigator.of(sheetContext).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondary,
                          foregroundColor: AppColors.textPrimary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text('Apply Filters'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProductListingViewModel>();
    final cartViewModel = context.read<CartViewModel>();
    final products = viewModel.products;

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
          viewModel.categoryTitle,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.card,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const CartView()),
              );
            },
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: AppColors.card,
              size: 24,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding =
              (constraints.maxWidth * 0.05).clamp(16.0, 24.0);

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Filter & Sort row
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: OutlinedButton(
                          onPressed: () => _showFilterSheet(context, viewModel),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: viewModel.hasActiveFilters
                                ? AppColors.lightAccent
                                : AppColors.card,
                            foregroundColor: AppColors.primary,
                            side: const BorderSide(
                              color: AppColors.primary,
                              width: 1.2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            textStyle: GoogleFonts.poppins(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: Text(
                            viewModel.hasActiveFilters ? 'Filter •' : 'Filter',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: OutlinedButton(
                          onPressed: () => _showSortSheet(context, viewModel),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.card,
                            foregroundColor: AppColors.primary,
                            side: const BorderSide(
                              color: AppColors.primary,
                              width: 1.2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            textStyle: GoogleFonts.poppins(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  'Sort: ${viewModel.sortOption.label}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 18,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                if (products.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 48),
                    child: Center(
                      child: Text(
                        'No products match the selected filters.',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  )
                else ...[
                  for (int row = 0; row < products.length; row += 2) ...[
                    if (row > 0) const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ProductCard(
                            product: products[row],
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => ProductDetailsView(
                                    product: products[row],
                                  ),
                                ),
                              );
                            },
                            onToggleFavorite: () =>
                                viewModel.toggleFavorite(products[row].id),
                            onAddToCart: () =>
                                cartViewModel.addProduct(products[row]),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: (row + 1) < products.length
                              ? ProductCard(
                                  product: products[row + 1],
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => ProductDetailsView(
                                          product: products[row + 1],
                                        ),
                                      ),
                                    );
                                  },
                                  onToggleFavorite: () => viewModel
                                      .toggleFavorite(products[row + 1].id),
                                  onAddToCart: () => cartViewModel
                                      .addProduct(products[row + 1]),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ],
                ],

                const SizedBox(height: 22),

                // Product count summary footer
                Center(
                  child: Text(
                    'Showing ${products.length} of ${viewModel.totalCategoryCount} products',
                    style: GoogleFonts.poppins(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),

                const SizedBox(height: 8),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: AppBottomNavBar(
        selectedIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).popUntil((route) => route.isFirst);
          } else if (index == 1) {
            Navigator.of(context).maybePop();
          } else if (index == 2) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const CartView()),
            );
          } else if (index == 3) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const OrdersView()),
            );
          } else if (index == 4) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ProfileView()),
            );
          }
        },
      ),
    );
  }
}
