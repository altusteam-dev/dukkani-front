class ShopData {
  const ShopData({
    required this.name,
    required this.owner,
    required this.phone,
    required this.address,
  });

  final String name;
  final String owner;
  final String phone;
  final String address;

  ShopData copyWith({
    String? name,
    String? owner,
    String? phone,
    String? address,
  }) => ShopData(
    name: name ?? this.name,
    owner: owner ?? this.owner,
    phone: phone ?? this.phone,
    address: address ?? this.address,
  );
}

class InvoiceDesign {
  const InvoiceDesign({
    required this.showOwner,
    required this.showPhone,
    required this.showAddress,
    required this.closing,
  });

  final bool showOwner;
  final bool showPhone;
  final bool showAddress;

  /// Phrase at the end of the invoice.
  final String closing;

  InvoiceDesign copyWith({
    bool? showOwner,
    bool? showPhone,
    bool? showAddress,
    String? closing,
  }) => InvoiceDesign(
    showOwner: showOwner ?? this.showOwner,
    showPhone: showPhone ?? this.showPhone,
    showAddress: showAddress ?? this.showAddress,
    closing: closing ?? this.closing,
  );
}
