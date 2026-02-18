part of 'option_bloc.dart';

enum OptionStatus { initial, loading, success, failure }

class OptionState extends Equatable {
  final OptionStatus status;
  final List<OptionValuePreset> valuePresets;
  final List<OptionGroup> groups;
  final List<OptionValue> values;
  final List<OptionGroupPreset> groupPresets;
  // final List<OptionGroupPresetGroup> groupPresetGroups;
  final List<ProductOptionGroupAssignment> assignments;
  final String? errorMessage;

  const OptionState({
    this.status = OptionStatus.initial,
    this.valuePresets = const [],
    this.groups = const [],
    this.values = const [],
    this.groupPresets = const [],
    this.assignments = const [],
    this.errorMessage,
  });

  OptionState copyWith({
    OptionStatus? status,
    List<OptionValuePreset>? valuePresets,
    List<OptionGroup>? groups,
    List<OptionValue>? values,
    List<OptionGroupPreset>? groupPresets,
    List<ProductOptionGroupAssignment>? assignments,
    String? errorMessage,
  }) {
    return OptionState(
      status: status ?? this.status,
      valuePresets: valuePresets ?? this.valuePresets,
      groups: groups ?? this.groups,
      values: values ?? this.values,
      groupPresets: groupPresets ?? this.groupPresets,
      assignments: assignments ?? this.assignments,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, valuePresets, groups, values, groupPresets, assignments, errorMessage];
}
