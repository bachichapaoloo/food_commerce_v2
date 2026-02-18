import 'package:equatable/equatable.dart';

class ProductOptionGroupAssignment extends Equatable {
  final int id;
  final String barcode;
  final int? groupPresetId;
  final int? optionGroupId;
  final int displayOrder;
  final bool isOverride;

  const ProductOptionGroupAssignment({
    required this.id,
    required this.barcode,
    this.groupPresetId,
    this.optionGroupId,
    this.displayOrder = 0,
    this.isOverride = false,
  });

  @override
  List<Object?> get props => [id, barcode, groupPresetId, optionGroupId, displayOrder, isOverride];
}
