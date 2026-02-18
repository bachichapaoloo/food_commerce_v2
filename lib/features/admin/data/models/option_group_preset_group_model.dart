import '../../domain/entities/option_group_preset_group.dart';

class OptionGroupPresetGroupModel extends OptionGroupPresetGroup {
  const OptionGroupPresetGroupModel({
    required super.id,
    required super.groupPresetId,
    required super.optionGroupId,
    super.displayOrder,
  });

  factory OptionGroupPresetGroupModel.fromJson(Map<String, dynamic> json) {
    return OptionGroupPresetGroupModel(
      id: json['id'],
      groupPresetId: json['group_preset_id'],
      optionGroupId: json['option_group_id'],
      displayOrder: json['display_order'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'group_preset_id': groupPresetId, 'option_group_id': optionGroupId, 'display_order': displayOrder};
  }
}
