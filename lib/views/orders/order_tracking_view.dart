import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_bottom_nav_bar.dart';
import '../../core/widgets/order_summary_card.dart';
import '../../models/order_model.dart';
import '../cart/cart_view.dart';
import '../categories/categories_view.dart';
import '../profile/profile_view.dart';
import 'orders_view.dart';

class _TrackingStep {
  final String title;
  final String subtitle;
  final bool isCompleted;

  const _TrackingStep({
    required this.title,
    required this.subtitle,
    required this.isCompleted,
  });
}

/// Order Tracking screen displaying order summary, status timeline, delivery details, and support CTA.
class OrderTrackingView extends StatelessWidget {
  final OrderItem order;

  const OrderTrackingView({
    super.key,
    required this.order,
  });

  List<_TrackingStep> _buildTimeline(OrderStatus status) {
    final packedDone =
        status == OrderStatus.shipped || status == OrderStatus.delivered;
    final shippedDone =
        status == OrderStatus.shipped || status == OrderStatus.delivered;
    final deliveredDone = status == OrderStatus.delivered;

    return [
      const _TrackingStep(
        title: 'Order placed',
        subtitle: '28 Dec, 10:12 AM',
        isCompleted: true,
      ),
      _TrackingStep(
        title: 'Packed',
        subtitle: packedDone ? '29 Dec, 2:40 PM' : 'Pending',
        isCompleted: packedDone,
      ),
      _TrackingStep(
        title: 'Shipped',
        subtitle: shippedDone ? '30 Dec, 9:05 AM' : 'Pending',
        isCompleted: shippedDone,
      ),
      _TrackingStep(
        title: 'Out for delivery',
        subtitle: deliveredDone ? '2 Jan, 8:30 AM' : 'Pending',
        isCompleted: deliveredDone,
      ),
      _TrackingStep(
        title: 'Delivered',
        subtitle: deliveredDone ? '2 Jan, 11:15 AM' : 'Expected 2 Jan',
        isCompleted: deliveredDone,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final steps = _buildTimeline(order.status);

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
          'Order Tracking',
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
                OrderSummaryCard(order: order),

                const SizedBox(height: 14),

                // Vertical order status timeline card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border, width: 1),
                  ),
                  child: Column(
                    children: List.generate(steps.length, (index) {
                      final step = steps[index];
                      final isLast = index == steps.length - 1;
                      final nextCompleted =
                          !isLast && steps[index + 1].isCompleted;

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 28,
                            child: Column(
                              children: [
                                Container(
                                  width: 26,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    color: step.isCompleted
                                        ? AppColors.success
                                        : AppColors.card,
                                    shape: BoxShape.circle,
                                    border: step.isCompleted
                                        ? null
                                        : Border.all(
                                            color: AppColors.border,
                                            width: 1.5,
                                          ),
                                  ),
                                  child: step.isCompleted
                                      ? const Icon(
                                          Icons.check_rounded,
                                          color: AppColors.card,
                                          size: 15,
                                        )
                                      : null,
                                ),
                                if (!isLast)
                                  Container(
                                    width: 2.5,
                                    height: 36,
                                    color: nextCompleted
                                        ? AppColors.success
                                        : AppColors.border,
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    step.title,
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: step.isCompleted
                                          ? AppColors.textPrimary
                                          : AppColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    step.subtitle,
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),

                const SizedBox(height: 14),

                // Delivery details card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border, width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Delivery details',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Anil Kumar, +91 98765 43210',
                        style: GoogleFonts.poppins(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '12 Rose Villa, Temple Road, Perumbavoor',
                        style: GoogleFonts.poppins(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Contact Support button
                SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Support team will reach out shortly.',
                            style: GoogleFonts.poppins(fontSize: 13),
                          ),
                          backgroundColor: AppColors.primary,
                        ),
                      );
                    },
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
                      textStyle: GoogleFonts.poppins(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: const Text('Contact Support'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: AppBottomNavBar(
        selectedIndex: 3,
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
          } else if (index == 4) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const ProfileView()),
            );
          }
        },
      ),
    );
  }
}
