import '../../domain/entities/option_value.dart';

class OptionValueModel extends OptionValue {
  const OptionValueModel({
    required super.id,
    super.valuePresetId,
    super.optionGroupId,
    super.alias,
    super.shouldUseAlias,
    required super.barcode,
    super.shouldUsePriceDelta,
    super.priceDelta,
    super.displayOrder,
  });

  factory OptionValueModel.fromJson(Map<String, dynamic> json) {
    return OptionValueModel(
      id: json['id'] as int,
      valuePresetId: json['value_preset_id'] as int?,
      optionGroupId: json['option_group_id'] as int?,
      alias: json['alias'] as String?,
      shouldUseAlias: json['should_use_alias'] as bool? ?? false,
      barcode: json['barcode'] as String,
      shouldUsePriceDelta: json['should_use_price_delta'] as bool? ?? false,
      priceDelta: (json['price_delta'] as num?)?.toDouble() ?? 0.0,
      displayOrder: json['display_order'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value_preset_id': valuePresetId,
      'option_group_id': optionGroupId,
      'alias': alias,
      'should_use_alias': shouldUseAlias,
      'barcode': barcode,
      'should_use_price_delta': shouldUsePriceDelta,
      'price_delta': priceDelta,
      'display_order': displayOrder,
    };
  }
}
