import '../../domain/entities/option_value_preset.dart';

class OptionValuePresetModel extends OptionValuePreset {
  const OptionValuePresetModel({required super.id, required super.name, super.createdAt});

  factory OptionValuePresetModel.fromJson(Map<String, dynamic> json) {
    return OptionValuePresetModel(
      id: json['id'] as int,
      name: json['name'] as String,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'created_at': createdAt?.toIso8601String()};
  }
}
