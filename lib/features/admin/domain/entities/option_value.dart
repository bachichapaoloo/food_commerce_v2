import 'package:equatable/equatable.dart';

class OptionValue extends Equatable {
  final int id;
  final int? valuePresetId;
  final int? optionGroupId;
  final String? alias;
  final bool shouldUseAlias;
  final String barcode;
  final bool shouldUsePriceDelta;
  final double priceDelta;
  final int displayOrder;

  const OptionValue({
    required this.id,
    this.valuePresetId,
    this.optionGroupId,
    this.alias,
    this.shouldUseAlias = false,
    required this.barcode,
    this.shouldUsePriceDelta = false,
    this.priceDelta = 0.0,
    this.displayOrder = 0,
  });

  @override
  List<Object?> get props => [
    id,
    valuePresetId,
    optionGroupId,
    alias,
    shouldUseAlias,
    barcode,
    shouldUsePriceDelta,
    priceDelta,
    displayOrder,
  ];
}
