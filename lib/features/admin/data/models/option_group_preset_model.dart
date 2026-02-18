import '../../domain/entities/option_group_preset.dart';

class OptionGroupPresetModel extends OptionGroupPreset {
  const OptionGroupPresetModel({required super.id, required super.name, super.createdAt});

  factory OptionGroupPresetModel.fromJson(Map<String, dynamic> json) {
    return OptionGroupPresetModel(
      id: json['id'],
      name: json['name'],
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at'].toString()) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name};
  }
}
