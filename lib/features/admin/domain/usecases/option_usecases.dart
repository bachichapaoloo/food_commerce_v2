import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/option_group.dart';
import '../entities/option_group_preset.dart';
import '../entities/option_group_preset_group.dart';
import '../entities/option_value.dart';
import '../entities/option_value_preset.dart';
import '../entities/product_option_group_assignment.dart';
import '../repositories/admin_repository.dart';

// Option Value Presets
class GetOptionValuePresets {
  final AdminRepository repository;
  GetOptionValuePresets(this.repository);
  Future<Either<Failure, List<OptionValuePreset>>> call() async => await repository.getOptionValuePresets();
}

class SaveOptionValuePreset {
  final AdminRepository repository;
  SaveOptionValuePreset(this.repository);
  Future<Either<Failure, void>> call(OptionValuePreset preset) async => await repository.saveOptionValuePreset(preset);
}

class DeleteOptionValuePreset {
  final AdminRepository repository;
  DeleteOptionValuePreset(this.repository);
  Future<Either<Failure, void>> call(int id) async => await repository.deleteOptionValuePreset(id);
}

// Option Groups
class GetOptionGroups {
  final AdminRepository repository;
  GetOptionGroups(this.repository);
  Future<Either<Failure, List<OptionGroup>>> call() async => await repository.getOptionGroups();
}

class SaveOptionGroup {
  final AdminRepository repository;
  SaveOptionGroup(this.repository);
  Future<Either<Failure, void>> call(OptionGroup group) async => await repository.saveOptionGroup(group);
}

class DeleteOptionGroup {
  final AdminRepository repository;
  DeleteOptionGroup(this.repository);
  Future<Either<Failure, void>> call(int id) async => await repository.deleteOptionGroup(id);
}

// Option Values
class GetOptionValues {
  final AdminRepository repository;
  GetOptionValues(this.repository);
  Future<Either<Failure, List<OptionValue>>> call() async => await repository.getOptionValues();
}

class SaveOptionValue {
  final AdminRepository repository;
  SaveOptionValue(this.repository);
  Future<Either<Failure, void>> call(OptionValue value) async => await repository.saveOptionValue(value);
}

class DeleteOptionValue {
  final AdminRepository repository;
  DeleteOptionValue(this.repository);
  Future<Either<Failure, void>> call(int id) async => await repository.deleteOptionValue(id);
}

// Option Group Presets
class GetOptionGroupPresets {
  final AdminRepository repository;
  GetOptionGroupPresets(this.repository);
  Future<Either<Failure, List<OptionGroupPreset>>> call() async => await repository.getOptionGroupPresets();
}

class SaveOptionGroupPreset {
  final AdminRepository repository;
  SaveOptionGroupPreset(this.repository);
  Future<Either<Failure, void>> call(OptionGroupPreset preset) async => await repository.saveOptionGroupPreset(preset);
}

class DeleteOptionGroupPreset {
  final AdminRepository repository;
  DeleteOptionGroupPreset(this.repository);
  Future<Either<Failure, void>> call(int id) async => await repository.deleteOptionGroupPreset(id);
}

// Option Group Preset Groups
class GetOptionGroupPresetGroups {
  final AdminRepository repository;
  GetOptionGroupPresetGroups(this.repository);
  Future<Either<Failure, List<OptionGroupPresetGroup>>> call(int presetId) async =>
      await repository.getOptionGroupPresetGroups(presetId);
}

class SaveOptionGroupPresetGroup {
  final AdminRepository repository;
  SaveOptionGroupPresetGroup(this.repository);
  Future<Either<Failure, void>> call(OptionGroupPresetGroup group) async =>
      await repository.saveOptionGroupPresetGroup(group);
}

class DeleteOptionGroupPresetGroup {
  final AdminRepository repository;
  DeleteOptionGroupPresetGroup(this.repository);
  Future<Either<Failure, void>> call(int id) async => await repository.deleteOptionGroupPresetGroup(id);
}

// Product Option Group Assignments
class GetProductAssignments {
  final AdminRepository repository;
  GetProductAssignments(this.repository);
  Future<Either<Failure, List<ProductOptionGroupAssignment>>> call(String barcode) async =>
      await repository.getProductAssignments(barcode);
}

class SaveProductAssignment {
  final AdminRepository repository;
  SaveProductAssignment(this.repository);
  Future<Either<Failure, void>> call(ProductOptionGroupAssignment assignment) async =>
      await repository.saveProductAssignment(assignment);
}

class DeleteProductAssignment {
  final AdminRepository repository;
  DeleteProductAssignment(this.repository);
  Future<Either<Failure, void>> call(int id) async => await repository.deleteProductAssignment(id);
}
