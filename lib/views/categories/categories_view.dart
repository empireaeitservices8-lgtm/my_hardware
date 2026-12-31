import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_bottom_nav_bar.dart';
import '../../core/widgets/hardware_illustrations.dart';
import '../../models/category_model.dart';
import '../../viewmodels/categories_viewmodel.dart';
import '../cart/cart_view.dart';
import '../orders/orders_view.dart';
import '../products/product_listing_view.dart';
import '../profile/profile_view.dart';

/// Categories directory page displaying all 8 hardware categories in a 2-column grid.
class CategoriesView extends StatelessWidget {
  final ValueChanged<CategoryItem>? onCategoryTap;
  final ValueChanged<int>? onBottomNavTap;

  const CategoriesView({
    super.key,
    this.onCategoryTap,
    this.onBottomNavTap,
  });

  HardwareIllustrationType _mapIllustration(String type) {
    switch (type) {
      case 'drill':
        return HardwareIllustrationType.drill;
      case 'paintBucket':
        return HardwareIllustrationType.paintBucket;
      case 'faucet':
        return HardwareIllustrationType.faucet;
      case 'hardHat':
        return HardwareIllustrationType.hardHat;
      case 'plumbing':
        return HardwareIllustrationType.plumbing;
      case 'electrical':
        return HardwareIllustrationType.electrical;
      case 'buildingMaterials':
        return HardwareIllustrationType.buildingMaterials;
      case 'kitchen':
        return HardwareIllustrationType.kitchen;
      default:
        return HardwareIllustrationType.drill;
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CategoriesViewModel>();
    final categories = viewModel.categories;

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
          'Categories',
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
              children: [
                for (int row = 0; row < categories.length; row += 2) ...[
                  if (row > 0) const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _CategoryDetailCard(
                          category: categories[row],
                          illustrationType: _mapIllustration(
                            categories[row].iconType,
                          ),
                          onTap: () {
                            viewModel.selectCategory(categories[row].id);
                            if (onCategoryTap != null) {
                              onCategoryTap!(categories[row]);
                            } else {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => ProductListingView(
                                    category: categories[row],
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: (row + 1) < categories.length
                            ? _CategoryDetailCard(
                                category: categories[row + 1],
                                illustrationType: _mapIllustration(
                                  categories[row + 1].iconType,
                                ),
                                onTap: () {
                                  viewModel.selectCategory(
                                    categories[row + 1].id,
                                  );
                                  if (onCategoryTap != null) {
                                    onCategoryTap!(categories[row + 1]);
                                  } else {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => ProductListingView(
                                          category: categories[row + 1],
                                        ),
                                      ),
                                    );
                                  }
                                },
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: AppBottomNavBar(
        selectedIndex: 1,
        onTap: (index) {
          if (index == 0) {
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
          } else {
            onBottomNavTap?.call(index);
          }
        },
      ),
    );
  }
}

class _CategoryDetailCard extends StatelessWidget {
  final CategoryItem category;
  final HardwareIllustrationType illustrationType;
  final VoidCallback onTap;

  const _CategoryDetailCard({
    required this.category,
    required this.illustrationType,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 100,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.lightAccent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: HardwareIllustration(type: illustrationType),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        category.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.secondary,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
