import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/hardware_logo_badge.dart';
import '../../auth/view_model/registration_viewmodel.dart';

/// Account registration screen for new users after phone OTP verification.
class RegistrationView extends StatefulWidget {
  final String phoneNumber;
  final VoidCallback? onRegistered;

  const RegistrationView({
    super.key,
    required this.phoneNumber,
    this.onRegistered,
  });

  @override
  State<RegistrationView> createState() => _RegistrationViewState();
}

class _RegistrationViewState extends State<RegistrationView> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<RegistrationViewModel>().initPhoneNumber(widget.phoneNumber);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _onCreateAccountPressed(
    RegistrationViewModel viewModel,
  ) async {
    FocusScope.of(context).unfocus();
    final success = await viewModel.submitRegistration();
    if (success && mounted) {
      widget.onRegistered?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<RegistrationViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final horizontalPadding = (width * 0.065).clamp(20.0, 28.0);
            final logoSize = (width * 0.165).clamp(58.0, 72.0);
            final headlineSize = (width * 0.064).clamp(22.0, 28.0);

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

                  const SizedBox(height: 22),

                  // App logo badge
                  Align(
                    alignment: Alignment.centerLeft,
                    child: HardwareLogoBadge(size: logoSize),
                  ),

                  const SizedBox(height: 24),

                  // Headline & subtitle
                  Text(
                    'Create your account',
                    style: GoogleFonts.poppins(
                      fontSize: headlineSize,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Just a few details to get started.',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 26),

                  // Full Name *
                  Text(
                    'Full Name *',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    onChanged: viewModel.setFullName,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textPrimary,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Enter your full name',
                      hintStyle: GoogleFonts.poppins(
                        fontSize: 15,
                        color: AppColors.textPrimary,
                      ),
                      filled: true,
                      fillColor: AppColors.card,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: viewModel.fullNameError != null
                              ? AppColors.error
                              : AppColors.border,
                          width: 1.2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: viewModel.fullNameError != null
                              ? AppColors.error
                              : AppColors.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  if (viewModel.fullNameError != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      viewModel.fullNameError!,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.error,
                      ),
                    ),
                  ],

                  const SizedBox(height: 18),

                  // Phone Number (verified)
                  Text(
                    'Phone Number (verified)',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 56,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: AppColors.lightAccent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      viewModel.verifiedPhoneNumber.isNotEmpty
                          ? viewModel.verifiedPhoneNumber
                          : '+91 98765 43210',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Email Address (optional)
                  Text(
                    'Email Address (optional)',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    onChanged: viewModel.setEmail,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textPrimary,
                    ),
                    decoration: InputDecoration(
                      hintText: 'name@example.com',
                      hintStyle: GoogleFonts.poppins(
                        fontSize: 15,
                        color: AppColors.textPrimary,
                      ),
                      filled: true,
                      fillColor: AppColors.card,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: viewModel.emailError != null
                              ? AppColors.error
                              : AppColors.border,
                          width: 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: viewModel.emailError != null
                              ? AppColors.error
                              : AppColors.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  if (viewModel.emailError != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      viewModel.emailError!,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.error,
                      ),
                    ),
                  ],

                  const SizedBox(height: 32),

                  // Create Account button
                  SizedBox(
                    height: 54,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: viewModel.isLoading
                          ? null
                          : () => _onCreateAccountPressed(viewModel),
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
                          : const Text('Create Account'),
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
