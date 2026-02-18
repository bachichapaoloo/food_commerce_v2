part of 'option_bloc.dart';

abstract class OptionEvent extends Equatable {
  const OptionEvent();
  @override
  List<Object?> get props => [];
}

class LoadOptionValuePresets extends OptionEvent {}

class SaveOptionValuePresetEvent extends OptionEvent {
  final OptionValuePreset preset;
  const SaveOptionValuePresetEvent(this.preset);
  @override
  List<Object?> get props => [preset];
}

class DeleteOptionValuePresetEvent extends OptionEvent {
  final int id;
  const DeleteOptionValuePresetEvent(this.id);
  @override
  List<Object?> get props => [id];
}

class LoadOptionGroups extends OptionEvent {}

class SaveOptionGroupEvent extends OptionEvent {
  final OptionGroup group;
  const SaveOptionGroupEvent(this.group);
  @override
  List<Object?> get props => [group];
}

class DeleteOptionGroupEvent extends OptionEvent {
  final int id;
  const DeleteOptionGroupEvent(this.id);
  @override
  List<Object?> get props => [id];
}

class LoadOptionValues extends OptionEvent {}

class SaveOptionValueEvent extends OptionEvent {
  final OptionValue value;
  const SaveOptionValueEvent(this.value);
  @override
  List<Object?> get props => [value];
}

class DeleteOptionValueEvent extends OptionEvent {
  final int id;
  const DeleteOptionValueEvent(this.id);
  @override
  List<Object?> get props => [id];
}

class LoadOptionGroupPresets extends OptionEvent {}

class SaveOptionGroupPresetEvent extends OptionEvent {
  final OptionGroupPreset preset;
  const SaveOptionGroupPresetEvent(this.preset);
  @override
  List<Object?> get props => [preset];
}

class DeleteOptionGroupPresetEvent extends OptionEvent {
  final int id;
  const DeleteOptionGroupPresetEvent(this.id);
  @override
  List<Object?> get props => [id];
}

class LoadProductAssignments extends OptionEvent {
  final String barcode;
  const LoadProductAssignments(this.barcode);
  @override
  List<Object?> get props => [barcode];
}

class SaveProductAssignmentEvent extends OptionEvent {
  final ProductOptionGroupAssignment assignment;
  const SaveProductAssignmentEvent(this.assignment);
  @override
  List<Object?> get props => [assignment];
}

class DeleteProductAssignmentEvent extends OptionEvent {
  final int id;
  const DeleteProductAssignmentEvent(this.id);
  @override
  List<Object?> get props => [id];
}

// Add others as needed
