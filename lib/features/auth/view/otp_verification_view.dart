import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../auth/view_model/otp_verification_viewmodel.dart';

/// OTP verification screen for entering the 4-digit verification code.
class OtpVerificationView extends StatefulWidget {
  final String phoneNumber;
  final VoidCallback? onVerified;

  const OtpVerificationView({
    super.key,
    required this.phoneNumber,
    this.onVerified,
  });

  @override
  State<OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<OtpVerificationView> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;
  int _focusedIndex = 0;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      OtpVerificationViewModel.otpLength,
      (_) => TextEditingController(),
    );
    _focusNodes = List.generate(
      OtpVerificationViewModel.otpLength,
      (index) {
        final node = FocusNode();
        node.addListener(() {
          if (node.hasFocus && mounted) {
            setState(() => _focusedIndex = index);
          }
        });
        return node;
      },
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<OtpVerificationViewModel>().initSession(widget.phoneNumber);
      _focusNodes.first.requestFocus();
    });
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _syncOtpToViewModel(OtpVerificationViewModel viewModel) {
    final code = _controllers.map((c) => c.text).join();
    viewModel.updateOtp(code);
  }

  void _handleDigitChanged(
    int index,
    String value,
    OtpVerificationViewModel viewModel,
  ) {
    // Handle pasted multi-digit OTP string.
    if (value.length > 1) {
      final digits = value.replaceAll(RegExp(r'\D'), '');
      for (int i = 0; i < OtpVerificationViewModel.otpLength; i++) {
        _controllers[i].text = i < digits.length ? digits[i] : '';
      }
      final nextIndex = digits.length.clamp(
        0,
        OtpVerificationViewModel.otpLength - 1,
      );
      _focusNodes[nextIndex].requestFocus();
      _syncOtpToViewModel(viewModel);
      return;
    }

    if (value.isNotEmpty && index < OtpVerificationViewModel.otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    _syncOtpToViewModel(viewModel);
  }

  Future<void> _onVerifyPressed(OtpVerificationViewModel viewModel) async {
    FocusScope.of(context).unfocus();
    final verified = await viewModel.verifyOtp();
    if (verified && mounted) {
      widget.onVerified?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<OtpVerificationViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final horizontalPadding = (width * 0.065).clamp(20.0, 28.0);
            final headlineSize = (width * 0.064).clamp(22.0, 28.0);
            const boxSpacing = 14.0;
            final availableWidth = width - (horizontalPadding * 2);
            final boxWidth =
                ((availableWidth - (boxSpacing * 3)) / 4).clamp(48.0, 64.0);
            final boxHeight = (boxWidth * 1.08).clamp(54.0, 68.0);

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Back arrow button
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 36,
                        minHeight: 36,
                      ),
                      alignment: Alignment.centerLeft,
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Headline & masked phone subtitle
                  Text(
                    'Verify your number',
                    style: GoogleFonts.poppins(
                      fontSize: headlineSize,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Code sent to ${viewModel.maskedPhoneNumber}',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 28),

                  // 4-digit OTP boxes
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      OtpVerificationViewModel.otpLength,
                      (index) {
                        final isFocused = _focusedIndex == index;
                        return Padding(
                          padding: EdgeInsets.only(
                            right: index < OtpVerificationViewModel.otpLength - 1
                                ? boxSpacing
                                : 0,
                          ),
                          child: SizedBox(
                            width: boxWidth,
                            height: boxHeight,
                            child: TextField(
                              controller: _controllers[index],
                              focusNode: _focusNodes[index],
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              maxLength: 1,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: (value) =>
                                  _handleDigitChanged(index, value, viewModel),
                              style: GoogleFonts.poppins(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                              decoration: InputDecoration(
                                counterText: '',
                                filled: true,
                                fillColor: AppColors.card,
                                contentPadding: EdgeInsets.zero,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                    color: isFocused
                                        ? AppColors.primary
                                        : AppColors.border,
                                    width: isFocused ? 1.5 : 1,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: AppColors.primary,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  if (viewModel.errorMessage != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      viewModel.errorMessage!,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.error,
                      ),
                    ),
                  ],

                  const SizedBox(height: 24),

                  // Resend countdown / Resend OTP action
                  Center(
                    child: viewModel.canResend
                        ? GestureDetector(
                            onTap: viewModel.resendOtp,
                            child: Text(
                              'Resend OTP',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primary,
                              ),
                            ),
                          )
                        : Text(
                            'Resend OTP in ${viewModel.formattedCountdown}',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSecondary,
                            ),
                          ),
                  ),

                  const SizedBox(height: 24),

                  // Verify & Continue button
                  SizedBox(
                    height: 54,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: viewModel.isLoading
                          ? null
                          : () => _onVerifyPressed(viewModel),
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
                      child: viewModel.isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: AppColors.textPrimary,
                              ),
                            )
                          : const Text('Verify & Continue'),
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Change phone number link
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).maybePop(),
                      child: Text(
                        'Change phone number',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
