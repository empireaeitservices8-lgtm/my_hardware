/// Represents a saved delivery address for the customer.
class AddressItem {
  final String id;
  final String label;
  final String contactName;
  final String contactPhone;
  final String line1;
  final String line2;
  final bool isDefault;

  const AddressItem({
    required this.id,
    required this.label,
    required this.contactName,
    required this.contactPhone,
    required this.line1,
    required this.line2,
    this.isDefault = false,
  });

  AddressItem copyWith({
    String? label,
    String? contactName,
    String? contactPhone,
    String? line1,
    String? line2,
    bool? isDefault,
  }) {
    return AddressItem(
      id: id,
      label: label ?? this.label,
      contactName: contactName ?? this.contactName,
      contactPhone: contactPhone ?? this.contactPhone,
      line1: line1 ?? this.line1,
      line2: line2 ?? this.line2,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
