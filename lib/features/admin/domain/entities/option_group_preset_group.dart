import 'package:equatable/equatable.dart';

class OptionGroupPresetGroup extends Equatable {
  final int id;
  final int groupPresetId;
  final int optionGroupId;
  final int displayOrder;

  const OptionGroupPresetGroup({
    required this.id,
    required this.groupPresetId,
    required this.optionGroupId,
    this.displayOrder = 0,
  });

  @override
  List<Object?> get props => [id, groupPresetId, optionGroupId, displayOrder];
}
