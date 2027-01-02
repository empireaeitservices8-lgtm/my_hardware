import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../models/address_model.dart';
import '../../../utils/app_build_methods.dart';
import '../view_model/add_address_viewmodel.dart';
import '../view_model/saved_addresses_viewmodel.dart';

/// Add New Address (and Edit Address) screen matching the MY HARDWARE design system.
class AddAddressView extends StatefulWidget {
  const AddAddressView({
    super.key,
    this.existingAddress,
  });

  final AddressItem? existingAddress;

  @override
  State<AddAddressView> createState() => _AddAddressViewState();
}

class _AddAddressViewState extends State<AddAddressView> {
  late final AddAddressViewModel _viewModel;
  late final TextEditingController _fullNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _houseController;
  late final TextEditingController _streetController;
  late final TextEditingController _cityController;
  late final TextEditingController _pinCodeController;

  bool get _isEditing => widget.existingAddress != null;

  @override
  void initState() {
    super.initState();
    _viewModel = AddAddressViewModel();

    final existing = widget.existingAddress;
    _viewModel.initializeFromExisting(existing);

    String initialHouse = '';
    String initialStreet = '';
    if (existing != null) {
      final commaIndex = existing.line1.indexOf(',');
      if (commaIndex != -1) {
        initialHouse = existing.line1.substring(0, commaIndex).trim();
        initialStreet = existing.line1.substring(commaIndex + 1).trim();
      } else {
        initialHouse = existing.line1.trim();
      }
    }

    _fullNameController = TextEditingController(
      text: existing?.contactName ?? 'Anil Kumar',
    );
    _phoneController = TextEditingController(
      text: existing?.contactPhone ?? '+91 98765 43210',
    );
    _houseController = TextEditingController(text: initialHouse);
    _streetController = TextEditingController(text: initialStreet);
    _cityController = TextEditingController(
      text: existing != null
          ? AddAddressViewModel.extractCity(existing.line2)
          : '',
    );
    _pinCodeController = TextEditingController(
      text: existing != null
          ? AddAddressViewModel.extractPin(existing.line2)
          : '',
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _houseController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _pinCodeController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  void _onSaveAddress() {
    FocusScope.of(context).unfocus();

    final errorMessage = _viewModel.validate(
      fullName: _fullNameController.text,
      phone: _phoneController.text,
      house: _houseController.text,
      street: _streetController.text,
      city: _cityController.text,
      pinCode: _pinCodeController.text,
    );

    if (errorMessage != null) {
      showToast(errorMessage, isError: true);
      return;
    }

    final savedAddressesVm = context.read<SavedAddressesViewModel>();
    final line1 = _viewModel.buildLine1(
      _houseController.text,
      _streetController.text,
    );
    final line2 = _viewModel.buildLine2(
      _cityController.text,
      _pinCodeController.text,
    );

    if (_isEditing) {
      savedAddressesVm.updateAddress(
        id: widget.existingAddress!.id,
        label: _viewModel.selectedAddressType,
        contactName: _fullNameController.text,
        contactPhone: _phoneController.text,
        line1: line1,
        line2: line2,
      );
      showToast('Address updated successfully.');
    } else {
      savedAddressesVm.addAddress(
        label: _viewModel.selectedAddressType,
        contactName: _fullNameController.text,
        contactPhone: _phoneController.text,
        line1: line1,
        line2: line2,
      );
      showToast('Address saved successfully.');
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AddAddressViewModel>.value(
      value: _viewModel,
      child: Scaffold(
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
            _isEditing ? 'Edit Address' : 'Add New Address',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.card,
            ),
          ),
        ),
        body: SafeArea(
          top: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final horizontalPadding =
                  (constraints.maxWidth * 0.055).clamp(18.0, 26.0);

              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        18,
                        horizontalPadding,
                        24,
                      ),
                      child: Consumer<AddAddressViewModel>(
                        builder: (context, vm, _) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _AddressInputField(
                                label: 'Full Name',
                                controller: _fullNameController,
                                hintText: 'Anil Kumar',
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                              ),
                              const SizedBox(height: 16),
                              _AddressInputField(
                                label: 'Phone Number',
                                controller: _phoneController,
                                hintText: '+91 98765 43210',
                                keyboardType: TextInputType.phone,
                                textInputAction: TextInputAction.next,
                              ),
                              const SizedBox(height: 16),
                              _AddressInputField(
                                label: 'House / Building',
                                controller: _houseController,
                                hintText: 'House name or number',
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                              ),
                              const SizedBox(height: 16),
                              _AddressInputField(
                                label: 'Street',
                                controller: _streetController,
                                hintText: 'Street and area',
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                              ),
                              const SizedBox(height: 16),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: _AddressInputField(
                                      label: 'City',
                                      controller: _cityController,
                                      hintText: 'City',
                                      textCapitalization:
                                          TextCapitalization.words,
                                      textInputAction: TextInputAction.next,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: _StateDropdownField(
                                      label: 'State',
                                      value: vm.selectedState,
                                      states: AddAddressViewModel.indianStates,
                                      onChanged: (value) {
                                        if (value != null) {
                                          vm.setStateName(value);
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              _AddressInputField(
                                label: 'PIN Code',
                                controller: _pinCodeController,
                                hintText: '6-digit PIN',
                                keyboardType: TextInputType.number,
                                textInputAction: TextInputAction.done,
                                maxLength: 6,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                              ),
                              const SizedBox(height: 22),
                              Text(
                                'Address Type',
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: AddAddressViewModel.addressTypes
                                    .asMap()
                                    .entries
                                    .map((entry) {
                                  final index = entry.key;
                                  final type = entry.value;
                                  final isSelected =
                                      vm.selectedAddressType == type;

                                  return Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        right: index <
                                                AddAddressViewModel
                                                        .addressTypes.length -
                                                    1
                                            ? 10
                                            : 0,
                                      ),
                                      child: _AddressTypeChip(
                                        label: type,
                                        isSelected: isSelected,
                                        onTap: () => vm.setAddressType(type),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),

                  // Bottom Save Address CTA
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      8,
                      horizontalPadding,
                      20,
                    ),
                    child: SizedBox(
                      height: 54,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _onSaveAddress,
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
                        child: Text(
                          _isEditing ? 'Update Address' : 'Save Address',
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AddressInputField extends StatelessWidget {
  const _AddressInputField({
    required this.label,
    required this.controller,
    required this.hintText,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.maxLength,
    this.inputFormatters,
  });

  final String label;
  final TextEditingController controller;
  final String hintText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          textCapitalization: textCapitalization,
          maxLength: maxLength,
          inputFormatters: inputFormatters,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
            ),
            counterText: '',
            filled: true,
            fillColor: AppColors.card,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 15,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: AppColors.border,
                width: 1,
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
      ],
    );
  }
}

class _StateDropdownField extends StatelessWidget {
  const _StateDropdownField({
    required this.label,
    required this.value,
    required this.states,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> states;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: AppColors.card,
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.primary,
                size: 22,
              ),
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
              ),
              items: states.map((state) {
                return DropdownMenuItem<String>(
                  value: state,
                  child: Text(
                    state,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

class _AddressTypeChip extends StatelessWidget {
  const _AddressTypeChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.secondary : AppColors.card,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? AppColors.secondary : AppColors.primary,
              width: 1.1,
            ),
          ),
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
