import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_bottom_nav_bar.dart';
import '../../viewmodels/profile_viewmodel.dart';
import '../cart/cart_view.dart';
import '../categories/categories_view.dart';
import '../orders/orders_view.dart';
import 'edit_profile_view.dart';
import 'saved_addresses_view.dart';

/// My Profile screen displaying user summary card, account menu options, and bottom navigation.
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Text(
            'Logout',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          content: Text(
            'Are you sure you want to logout of MY HARDWARE?',
            style: GoogleFonts.poppins(
              fontSize: 13.5,
              color: AppColors.textSecondary,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: TextButton.styleFrom(foregroundColor: AppColors.error),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (shouldLogout == true && context.mounted) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProfileViewModel>();

    final menuItems = [
      (
        icon: Icons.edit_outlined,
        title: 'Edit Profile',
        isDestructive: false,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const EditProfileView()),
          );
        },
      ),
      (
        icon: Icons.inventory_2_outlined,
        title: 'My Orders',
        isDestructive: false,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const OrdersView()),
          );
        },
      ),
      (
        icon: Icons.location_on_outlined,
        title: 'Saved Addresses',
        isDestructive: false,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const SavedAddressesView(),
            ),
          );
        },
      ),
      (
        icon: Icons.favorite_border_rounded,
        title: 'Wishlist',
        isDestructive: false,
        onTap: () {},
      ),
      (
        icon: Icons.help_outline_rounded,
        title: 'Help & Support',
        isDestructive: false,
        onTap: () {},
      ),
      (
        icon: Icons.info_outline_rounded,
        title: 'About Us',
        isDestructive: false,
        onTap: () {},
      ),
      (
        icon: Icons.verified_user_outlined,
        title: 'Privacy Policy',
        isDestructive: false,
        onTap: () {},
      ),
      (
        icon: Icons.description_outlined,
        title: 'Terms and Conditions',
        isDestructive: false,
        onTap: () {},
      ),
      (
        icon: Icons.logout_rounded,
        title: 'Logout',
        isDestructive: true,
        onTap: () => _confirmLogout(context),
      ),
    ];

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
          'My Profile',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.card,
          ),
        ),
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
                // User info card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border, width: 1),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: const BoxDecoration(
                          color: AppColors.lightAccent,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            viewModel.initials,
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              viewModel.name,
                              style: GoogleFonts.poppins(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w800,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              viewModel.phone,
                              style: GoogleFonts.poppins(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            if (viewModel.email.isNotEmpty) ...[
                              const SizedBox(height: 1),
                              Text(
                                viewModel.email,
                                style: GoogleFonts.poppins(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // Menu items card
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border, width: 1),
                  ),
                  child: Column(
                    children: List.generate(menuItems.length, (index) {
                      final item = menuItems[index];
                      final isLast = index == menuItems.length - 1;
                      final iconColor = item.isDestructive
                          ? AppColors.error
                          : AppColors.primary;
                      final textColor = item.isDestructive
                          ? AppColors.error
                          : AppColors.textPrimary;

                      return Column(
                        children: [
                          InkWell(
                            onTap: item.onTap,
                            borderRadius: BorderRadius.vertical(
                              top: index == 0
                                  ? const Radius.circular(18)
                                  : Radius.zero,
                              bottom: isLast
                                  ? const Radius.circular(18)
                                  : Radius.zero,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 15,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    item.icon,
                                    size: 20,
                                    color: iconColor,
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: textColor,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.chevron_right_rounded,
                                    size: 20,
                                    color: AppColors.textSecondary,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (!isLast)
                            const Divider(
                              height: 1,
                              indent: 16,
                              endIndent: 16,
                              color: AppColors.border,
                            ),
                        ],
                      );
                    }),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: AppBottomNavBar(
        selectedIndex: 4,
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).popUntil((route) => route.isFirst);
          } else if (index == 1) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const CategoriesView()),
            );
          } else if (index == 2) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const CartView()),
            );
          } else if (index == 3) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const OrdersView()),
            );
          }
        },
      ),
    );
  }
}
