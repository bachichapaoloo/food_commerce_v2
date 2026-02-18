import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/category.dart';
import '../entities/department.dart';
import '../entities/item.dart';
import '../entities/option_group.dart';
import '../entities/option_group_preset.dart';
import '../entities/option_group_preset_group.dart';
import '../entities/option_value.dart';
import '../entities/option_value_preset.dart';
import '../entities/product_option_group_assignment.dart';

abstract class AdminRepository {
  // Department
  Future<Either<Failure, List<Department>>> getDepartments();
  Future<Either<Failure, void>> saveDepartment(Department department);
  Future<Either<Failure, void>> deleteDepartment(int id);

  // Category
  Future<Either<Failure, List<Category>>> getCategories();
  Future<Either<Failure, void>> saveCategory(Category category);
  Future<Either<Failure, void>> deleteCategory(int id);

  // Item
  Future<Either<Failure, List<Item>>> getItems();
  Future<Either<Failure, void>> saveItem(Item item);
  Future<Either<Failure, void>> deleteItem(int id);

  // Option Value Presets
  Future<Either<Failure, List<OptionValuePreset>>> getOptionValuePresets();
  Future<Either<Failure, void>> saveOptionValuePreset(OptionValuePreset preset);
  Future<Either<Failure, void>> deleteOptionValuePreset(int id);

  // Option Groups
  Future<Either<Failure, List<OptionGroup>>> getOptionGroups();
  Future<Either<Failure, void>> saveOptionGroup(OptionGroup group);
  Future<Either<Failure, void>> deleteOptionGroup(int id);

  // Option Values
  Future<Either<Failure, List<OptionValue>>> getOptionValues(); // Might need filter by group
  Future<Either<Failure, void>> saveOptionValue(OptionValue value);
  Future<Either<Failure, void>> deleteOptionValue(int id);

  // Option Group Presets
  Future<Either<Failure, List<OptionGroupPreset>>> getOptionGroupPresets();
  Future<Either<Failure, void>> saveOptionGroupPreset(OptionGroupPreset preset);
  Future<Either<Failure, void>> deleteOptionGroupPreset(int id);

  // Option Group Preset Groups
  Future<Either<Failure, List<OptionGroupPresetGroup>>> getOptionGroupPresetGroups(int presetId);
  Future<Either<Failure, void>> saveOptionGroupPresetGroup(OptionGroupPresetGroup groupPresetGroup);
  Future<Either<Failure, void>> deleteOptionGroupPresetGroup(int id);

  // Product Assignments
  Future<Either<Failure, List<ProductOptionGroupAssignment>>> getProductAssignments(String barcode);
  Future<Either<Failure, void>> saveProductAssignment(ProductOptionGroupAssignment assignment);
  Future<Either<Failure, void>> deleteProductAssignment(int id);
}
