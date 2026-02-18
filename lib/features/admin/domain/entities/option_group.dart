import 'package:equatable/equatable.dart';

class OptionGroup extends Equatable {
  final int id;
  final String name;
  final bool isRequired;
  final int selectionType; // 0: Single, 1: Multiple
  final int? maxSelect;
  final int? valuePresetId;

  const OptionGroup({
    required this.id,
    required this.name,
    this.isRequired = false,
    this.selectionType = 0,
    this.maxSelect,
    this.valuePresetId,
  });

  @override
  List<Object?> get props => [id, name, isRequired, selectionType, maxSelect, valuePresetId];
}
