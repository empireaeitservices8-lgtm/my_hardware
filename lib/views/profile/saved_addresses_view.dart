import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_bottom_nav_bar.dart';
import '../../models/address_model.dart';
import '../../viewmodels/saved_addresses_viewmodel.dart';
import '../cart/cart_view.dart';
import '../categories/categories_view.dart';
import '../orders/orders_view.dart';

/// Saved Addresses screen for viewing, adding, editing, deleting, and setting default addresses.
class SavedAddressesView extends StatelessWidget {
  const SavedAddressesView({super.key});

  Future<void> _showAddressFormSheet(
    BuildContext context,
    SavedAddressesViewModel viewModel, {
    AddressItem? existing,
  }) async {
    final labelController = TextEditingController(
      text: existing?.label ?? '',
    );
    final nameController = TextEditingController(
      text: existing?.contactName ?? 'Anil Kumar',
    );
    final phoneController = TextEditingController(
      text: existing?.contactPhone ?? '+91 98765 43210',
    );
    final line1Controller = TextEditingController(
      text: existing?.line1 ?? '',
    );
    final line2Controller = TextEditingController(
      text: existing?.line2 ?? '',
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.viewInsetsOf(sheetContext).bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  existing == null ? 'Add New Address' : 'Edit Address',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: labelController,
                  decoration: const InputDecoration(
                    labelText: 'Label (e.g. Home, Work)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Contact Name'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Phone Number'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: line1Controller,
                  decoration: const InputDecoration(
                    labelText: 'House / Street / Building',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: line2Controller,
                  decoration: const InputDecoration(
                    labelText: 'City, State & PIN',
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      if (line1Controller.text.trim().isEmpty) return;
                      if (existing == null) {
                        viewModel.addAddress(
                          label: labelController.text,
                          contactName: nameController.text,
                          contactPhone: phoneController.text,
                          line1: line1Controller.text,
                          line2: line2Controller.text,
                        );
                      } else {
                        viewModel.updateAddress(
                          id: existing.id,
                          label: labelController.text,
                          contactName: nameController.text,
                          contactPhone: phoneController.text,
                          line1: line1Controller.text,
                          line2: line2Controller.text,
                        );
                      }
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
                    child: Text(
                      existing == null ? 'Save Address' : 'Update Address',
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    labelController.dispose();
    nameController.dispose();
    phoneController.dispose();
    line1Controller.dispose();
    line2Controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<SavedAddressesViewModel>();
    final addresses = viewModel.addresses;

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
          'Saved Addresses',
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

          return Column(
            children: [
              Expanded(
                child: addresses.isEmpty
                    ? Center(
                        child: Text(
                          'No saved addresses yet.',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding,
                          vertical: 16,
                        ),
                        child: Column(
                          children: addresses.map((address) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: _AddressCard(
                                address: address,
                                onEdit: () => _showAddressFormSheet(
                                  context,
                                  viewModel,
                                  existing: address,
                                ),
                                onDelete: () =>
                                    viewModel.deleteAddress(address.id),
                                onSetDefault: () =>
                                    viewModel.setDefault(address.id),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
              ),

              // + Add New Address CTA
              Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  8,
                  horizontalPadding,
                  16,
                ),
                child: SizedBox(
                  height: 54,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () =>
                        _showAddressFormSheet(context, viewModel),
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
                    child: const Text('+ Add New Address'),
                  ),
                ),
              ),
            ],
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
          } else if (index == 4) {
            Navigator.of(context).maybePop();
          }
        },
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  final AddressItem address;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onSetDefault;

  const _AddressCard({
    required this.address,
    required this.onEdit,
    required this.onDelete,
    required this.onSetDefault,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: address.isDefault ? AppColors.primary : AppColors.border,
          width: address.isDefault ? 1.2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                address.label,
                style: GoogleFonts.poppins(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
              if (address.isDefault)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Default',
                    style: GoogleFonts.poppins(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${address.contactName}, ${address.contactPhone}',
            style: GoogleFonts.poppins(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${address.line1}\n${address.line2}',
            style: GoogleFonts.poppins(
              fontSize: 12.5,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
              height: 1.45,
            ),
          ),
          const Divider(height: 22, color: AppColors.border),
          Row(
            children: [
              InkWell(
                onTap: onEdit,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.edit_outlined,
                      size: 17,
                      color: AppColors.textPrimary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Edit',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              InkWell(
                onTap: onDelete,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.delete_outline_rounded,
                      size: 17,
                      color: AppColors.error,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Delete',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.error,
                      ),
                    ),
                  ],
                ),
              ),
              if (!address.isDefault) ...[
                const Spacer(),
                InkWell(
                  onTap: onSetDefault,
                  child: Text(
                    'Set as default',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
