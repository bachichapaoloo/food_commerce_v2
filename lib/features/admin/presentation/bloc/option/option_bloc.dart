import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/option_group.dart';
import '../../../domain/entities/option_group_preset.dart';

import '../../../domain/entities/option_value.dart';
import '../../../domain/entities/option_value_preset.dart';
import '../../../domain/entities/product_option_group_assignment.dart';
import '../../../domain/usecases/option_usecases.dart';

part 'option_event.dart';
part 'option_state.dart';

class OptionBloc extends Bloc<OptionEvent, OptionState> {
  final GetOptionValuePresets getOptionValuePresets;
  final SaveOptionValuePreset saveOptionValuePreset;
  final DeleteOptionValuePreset deleteOptionValuePreset;

  final GetOptionGroups getOptionGroups;
  final SaveOptionGroup saveOptionGroup;
  final DeleteOptionGroup deleteOptionGroup;

  final GetOptionValues getOptionValues;
  final SaveOptionValue saveOptionValue;
  final DeleteOptionValue deleteOptionValue;

  final GetOptionGroupPresets getOptionGroupPresets;
  final SaveOptionGroupPreset saveOptionGroupPreset;
  final DeleteOptionGroupPreset deleteOptionGroupPreset;

  final GetOptionGroupPresetGroups getOptionGroupPresetGroups;
  final SaveOptionGroupPresetGroup saveOptionGroupPresetGroup;
  final DeleteOptionGroupPresetGroup deleteOptionGroupPresetGroup;

  final GetProductAssignments getProductAssignments;
  final SaveProductAssignment saveProductAssignment;
  final DeleteProductAssignment deleteProductAssignment;

  OptionBloc({
    required this.getOptionValuePresets,
    required this.saveOptionValuePreset,
    required this.deleteOptionValuePreset,
    required this.getOptionGroups,
    required this.saveOptionGroup,
    required this.deleteOptionGroup,
    required this.getOptionValues,
    required this.saveOptionValue,
    required this.deleteOptionValue,
    required this.getOptionGroupPresets,
    required this.saveOptionGroupPreset,
    required this.deleteOptionGroupPreset,
    required this.getOptionGroupPresetGroups,
    required this.saveOptionGroupPresetGroup,
    required this.deleteOptionGroupPresetGroup,
    required this.getProductAssignments,
    required this.saveProductAssignment,
    required this.deleteProductAssignment,
  }) : super(const OptionState()) {
    on<LoadOptionValuePresets>(_onLoadValuePresets);
    on<SaveOptionValuePresetEvent>(_onSaveValuePreset);
    on<DeleteOptionValuePresetEvent>(_onDeleteValuePreset);

    // ... logic for other events
    on<LoadOptionGroups>(_onLoadOptionGroups);
    on<SaveOptionGroupEvent>(_onSaveOptionGroup);
    on<DeleteOptionGroupEvent>(_onDeleteOptionGroup);

    on<LoadOptionValues>(_onLoadOptionValues);
    on<SaveOptionValueEvent>(_onSaveOptionValue);
    on<DeleteOptionValueEvent>(_onDeleteOptionValue);

    on<LoadOptionGroupPresets>(_onLoadOptionGroupPresets);
    on<SaveOptionGroupPresetEvent>(_onSaveOptionGroupPreset);
    on<DeleteOptionGroupPresetEvent>(_onDeleteOptionGroupPreset);

    on<LoadProductAssignments>(_onLoadProductAssignments);
    on<SaveProductAssignmentEvent>(_onSaveProductAssignment);
    on<DeleteProductAssignmentEvent>(_onDeleteProductAssignment);
  }

  Future<void> _onLoadValuePresets(LoadOptionValuePresets event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await getOptionValuePresets();
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (presets) => emit(state.copyWith(status: OptionStatus.success, valuePresets: presets)),
    );
  }

  Future<void> _onSaveValuePreset(SaveOptionValuePresetEvent event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await saveOptionValuePreset(event.preset);
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (_) => add(LoadOptionValuePresets()),
    );
  }

  Future<void> _onDeleteValuePreset(DeleteOptionValuePresetEvent event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await deleteOptionValuePreset(event.id);
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (_) => add(LoadOptionValuePresets()),
    );
  }

  Future<void> _onLoadOptionGroups(LoadOptionGroups event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await getOptionGroups();
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (groups) => emit(state.copyWith(status: OptionStatus.success, groups: groups)),
    );
  }

  Future<void> _onSaveOptionGroup(SaveOptionGroupEvent event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await saveOptionGroup(event.group);
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (_) => add(LoadOptionGroups()),
    );
  }

  Future<void> _onDeleteOptionGroup(DeleteOptionGroupEvent event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await deleteOptionGroup(event.id);
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (_) => add(LoadOptionGroups()),
    );
  }

  Future<void> _onLoadOptionValues(LoadOptionValues event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await getOptionValues();
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (values) => emit(state.copyWith(status: OptionStatus.success, values: values)),
    );
  }

  Future<void> _onSaveOptionValue(SaveOptionValueEvent event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await saveOptionValue(event.value);
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (_) => add(LoadOptionValues()), // In real app, might filter by group
    );
  }

  Future<void> _onDeleteOptionValue(DeleteOptionValueEvent event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await deleteOptionValue(event.id);
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (_) => add(LoadOptionValues()),
    );
  }

  Future<void> _onLoadOptionGroupPresets(LoadOptionGroupPresets event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await getOptionGroupPresets();
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (presets) => emit(state.copyWith(status: OptionStatus.success, groupPresets: presets)),
    );
  }

  Future<void> _onSaveOptionGroupPreset(SaveOptionGroupPresetEvent event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await saveOptionGroupPreset(event.preset);
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (_) => add(LoadOptionGroupPresets()),
    );
  }

  Future<void> _onDeleteOptionGroupPreset(DeleteOptionGroupPresetEvent event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await deleteOptionGroupPreset(event.id);
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (_) => add(LoadOptionGroupPresets()),
    );
  }

  Future<void> _onLoadProductAssignments(LoadProductAssignments event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await getProductAssignments(event.barcode);
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (assignments) => emit(state.copyWith(status: OptionStatus.success, assignments: assignments)),
    );
  }

  Future<void> _onSaveProductAssignment(SaveProductAssignmentEvent event, Emitter<OptionState> emit) async {
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await saveProductAssignment(event.assignment);
    result.fold(
      (failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)),
      (_) => add(LoadProductAssignments(event.assignment.barcode)),
    );
  }

  Future<void> _onDeleteProductAssignment(DeleteProductAssignmentEvent event, Emitter<OptionState> emit) async {
    // Note: Delete requires reloading. But we don't know the barcode here easily unless we store it in state or event.
    // For now, we might need to rely on the UI to reload or store current barcode in state.
    // Let's assume the UI will trigger reload or we simply emit success.
    // Ideally DeleteProductAssignmentEvent should carry barcode or we store 'currentBarcode' in state.
    // PROPOSAL: Update state to have 'currentBarcode'? Or just emit success and let UI handle reload?
    // Let's emitted success. UI in dialog is listening to state.
    // If UI re-adds LoadProductAssignments(barcode), it works.
    emit(state.copyWith(status: OptionStatus.loading));
    final result = await deleteProductAssignment(event.id);
    result.fold((failure) => emit(state.copyWith(status: OptionStatus.failure, errorMessage: failure.message)), (_) {
      // We can't auto-reload without barcode.
      // We will just emit success. The UI should probably handle re-fetching if needed,
      // or we can try to find the assignment in local state to get barcode?
      // final assignment = state.assignments.firstWhere((e) => e.id == event.id, orElse: () => null);
      // if (assignment != null) add(LoadProductAssignments(assignment.barcode));
      // Using safe access:
      final assignment = state.assignments.where((element) => element.id == event.id).firstOrNull;
      if (assignment != null) {
        add(LoadProductAssignments(assignment.barcode));
      } else {
        emit(state.copyWith(status: OptionStatus.success));
      }
    });
  }
}
