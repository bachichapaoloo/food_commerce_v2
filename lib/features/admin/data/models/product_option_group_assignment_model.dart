import '../../domain/entities/product_option_group_assignment.dart';

class ProductOptionGroupAssignmentModel extends ProductOptionGroupAssignment {
  const ProductOptionGroupAssignmentModel({
    required super.id,
    required super.barcode,
    super.groupPresetId,
    super.optionGroupId,
    super.displayOrder,
    super.isOverride,
  });

  factory ProductOptionGroupAssignmentModel.fromJson(Map<String, dynamic> json) {
    return ProductOptionGroupAssignmentModel(
      id: json['id'] as int,
      barcode: json['barcode'] as String,
      groupPresetId: json['group_preset_id'] as int?,
      optionGroupId: json['option_group_id'] as int?,
      displayOrder: json['display_order'] as int? ?? 0,
      isOverride: json['is_override'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'barcode': barcode,
      'group_preset_id': groupPresetId,
      'option_group_id': optionGroupId,
      'display_order': displayOrder,
      'is_override': isOverride,
    };
  }
}
