import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/product_card.dart';
import '../../models/order_model.dart';
import 'order_tracking_view.dart';

/// Order confirmation screen shown after placing an order from Checkout.
class OrderSuccessView extends StatelessWidget {
  final String orderId;
  final String customerFirstName;
  final int itemCount;
  final String paymentLabel;
  final String arrivingDate;
  final int totalAmount;
  final VoidCallback? onTrackOrder;

  const OrderSuccessView({
    super.key,
    required this.orderId,
    required this.customerFirstName,
    required this.itemCount,
    required this.paymentLabel,
    this.arrivingDate = 'Sat, 2 Jan',
    required this.totalAmount,
    this.onTrackOrder,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final horizontalPadding = (width * 0.065).clamp(20.0, 28.0);

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 20,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 40,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),

                    // Success checkmark badge with confetti dots
                    Column(
                      children: [
                        SizedBox(
                          width: 210,
                          height: 176,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 156,
                                height: 156,
                                decoration: const BoxDecoration(
                                  color: AppColors.lightAccent,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Container(
                                    width: 106,
                                    height: 106,
                                    decoration: const BoxDecoration(
                                      color: AppColors.success,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.check_rounded,
                                      color: AppColors.card,
                                      size: 54,
                                    ),
                                  ),
                                ),
                              ),
                              // Decorative copper confetti dots
                              const Positioned(
                                top: 22,
                                left: 16,
                                child: _ConfettiDot(),
                              ),
                              const Positioned(
                                top: 38,
                                right: 14,
                                child: _ConfettiDot(),
                              ),
                              const Positioned(
                                bottom: 26,
                                left: 20,
                                child: _ConfettiDot(),
                              ),
                              const Positioned(
                                bottom: 22,
                                right: 24,
                                child: _ConfettiDot(),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        Text(
                          'Order placed!',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "Thank you, $customerFirstName. We're packing your order.",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textSecondary,
                          ),
                        ),

                        const SizedBox(height: 26),

                        // Order details summary card
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: AppColors.border,
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              _OrderDetailRow(
                                label: 'Order ID',
                                value: orderId,
                              ),
                              const SizedBox(height: 10),
                              _OrderDetailRow(
                                label: 'Items',
                                value: '$itemCount',
                              ),
                              const SizedBox(height: 10),
                              _OrderDetailRow(
                                label: 'Payment',
                                value: paymentLabel,
                              ),
                              const SizedBox(height: 10),
                              _OrderDetailRow(
                                label: 'Arriving',
                                value: arrivingDate,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Total paid',
                                    style: GoogleFonts.poppins(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    formatInrPrice(totalAmount),
                                    style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Action buttons
                    Padding(
                      padding: const EdgeInsets.only(top: 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            height: 54,
                            child: ElevatedButton(
                              onPressed: onTrackOrder ??
                                  () {
                                    Navigator.of(context).pushReplacement(
                                      MaterialPageRoute<void>(
                                        builder: (_) => OrderTrackingView(
                                          order: OrderItem(
                                            orderId: orderId,
                                            itemTitle: 'Impact Drill 13mm',
                                            dateAndPayment:
                                                '28 Dec 2026, $paymentLabel',
                                            totalAmount: totalAmount,
                                            status: OrderStatus.shipped,
                                            illustrationType: 'drill',
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.secondary,
                                foregroundColor: AppColors.textPrimary,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                textStyle: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              child: const Text('Track Order'),
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 54,
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.of(context)
                                    .popUntil((route) => route.isFirst);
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
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              child: const Text('Continue Shopping'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ConfettiDot extends StatelessWidget {
  const _ConfettiDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 9,
      height: 9,
      decoration: const BoxDecoration(
        color: AppColors.secondary,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _OrderDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _OrderDetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
