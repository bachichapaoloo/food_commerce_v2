import '../../domain/entities/option_group.dart';

class OptionGroupModel extends OptionGroup {
  const OptionGroupModel({
    required super.id,
    required super.name,
    super.isRequired,
    super.selectionType,
    super.maxSelect,
    super.valuePresetId,
  });

  factory OptionGroupModel.fromJson(Map<String, dynamic> json) {
    return OptionGroupModel(
      id: json['id'] as int,
      name: json['name'] as String,
      isRequired: json['is_required'] as bool? ?? false,
      selectionType: json['selection_type'] as int? ?? 0,
      maxSelect: json['max_select'] as int?,
      valuePresetId: json['value_preset_id'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'is_required': isRequired,
      'selection_type': selectionType,
      'max_select': maxSelect,
      'value_preset_id': valuePresetId,
    };
  }
}
