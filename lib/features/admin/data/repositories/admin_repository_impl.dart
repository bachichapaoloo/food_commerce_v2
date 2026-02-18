import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/department.dart';
import '../../domain/entities/item.dart';
import '../../domain/entities/option_group.dart';
import '../../domain/entities/option_group_preset.dart';
import '../../domain/entities/option_group_preset_group.dart';
import '../../domain/entities/option_value.dart';
import '../../domain/entities/option_value_preset.dart';
import '../../domain/entities/product_option_group_assignment.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/admin_remote_data_source.dart';
import '../models/department_model.dart';
import '../models/category_model.dart';
import '../models/item_model.dart';
import '../models/option_group_model.dart';
import '../models/option_value_model.dart';
import '../models/option_value_preset_model.dart';
import '../models/product_option_group_assignment_model.dart';

class AdminRepositoryImpl implements AdminRepository {
  final AdminRemoteDataSource remoteDataSource;

  AdminRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Department>>> getDepartments() async {
    try {
      final result = await remoteDataSource.getDepartments();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveDepartment(Department department) async {
    try {
      final model = DepartmentModel(
        id: department.id,
        deptName: department.deptName,
        deptDesc: department.deptDesc,
        deptImage: department.deptImage,
        seqNum: department.seqNum,
        isVatable: department.isVatable,
      );
      await remoteDataSource.saveDepartment(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteDepartment(int id) async {
    try {
      await remoteDataSource.deleteDepartment(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Category>>> getCategories() async {
    try {
      final result = await remoteDataSource.getCategories();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveCategory(Category category) async {
    try {
      final model = CategoryModel(
        id: category.id,
        catName: category.catName,
        catDesc: category.catDesc,
        catImage: category.catImage,
        seqNum: category.seqNum,
        deptId: category.deptId,
      );
      await remoteDataSource.saveCategory(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCategory(int id) async {
    try {
      await remoteDataSource.deleteCategory(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Item>>> getItems() async {
    try {
      final result = await remoteDataSource.getItems();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveItem(Item item) async {
    try {
      final model = ItemModel(
        id: item.id,
        barcode: item.barcode,
        itemCode: item.itemCode,
        itemDesc: item.itemDesc,
        itemDetails: item.itemDetails,
        labelName: item.labelName,
        isLabelSameWithReceipt: item.isLabelSameWithReceipt,
        itemStatus: item.itemStatus,
        printDesc: item.printDesc,
        categoryId: item.categoryId,
        deptId: item.deptId,
        costPrice: item.costPrice,
        markUp: item.markUp,
        price: item.price,
        price1: item.price1,
        price2: item.price2,
        price3: item.price3,
        price4: item.price4,
        price5: item.price5,
        convQty: item.convQty,
        dTranDate: item.dTranDate,
        dateChange: item.dateChange,
        discAmt: item.discAmt,
        assignedPrinter: item.assignedPrinter,
        discExempt: item.discExempt,
        nonVat: item.nonVat,
        isCombo: item.isCombo,
        dispImage: item.dispImage,
      );
      await remoteDataSource.saveItem(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteItem(int id) async {
    try {
      await remoteDataSource.deleteItem(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<OptionValuePreset>>> getOptionValuePresets() async {
    try {
      final result = await remoteDataSource.getOptionValuePresets();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveOptionValuePreset(OptionValuePreset preset) async {
    try {
      final model = OptionValuePresetModel(id: preset.id, name: preset.name, createdAt: preset.createdAt);
      await remoteDataSource.saveOptionValuePreset(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteOptionValuePreset(int id) async {
    try {
      await remoteDataSource.deleteOptionValuePreset(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<OptionGroup>>> getOptionGroups() async {
    try {
      final result = await remoteDataSource.getOptionGroups();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveOptionGroup(OptionGroup group) async {
    try {
      final model = OptionGroupModel(
        id: group.id,
        name: group.name,
        isRequired: group.isRequired,
        selectionType: group.selectionType,
        maxSelect: group.maxSelect,
        valuePresetId: group.valuePresetId,
      );
      await remoteDataSource.saveOptionGroup(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteOptionGroup(int id) async {
    try {
      await remoteDataSource.deleteOptionGroup(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<OptionValue>>> getOptionValues() async {
    try {
      final result = await remoteDataSource.getOptionValues();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveOptionValue(OptionValue value) async {
    try {
      final model = OptionValueModel(
        id: value.id,
        valuePresetId: value.valuePresetId,
        optionGroupId: value.optionGroupId,
        alias: value.alias,
        shouldUseAlias: value.shouldUseAlias,
        barcode: value.barcode,
        shouldUsePriceDelta: value.shouldUsePriceDelta,
        priceDelta: value.priceDelta,
        displayOrder: value.displayOrder,
      );
      await remoteDataSource.saveOptionValue(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteOptionValue(int id) async {
    try {
      await remoteDataSource.deleteOptionValue(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductOptionGroupAssignment>>> getProductAssignments(String barcode) async {
    try {
      final result = await remoteDataSource.getProductAssignments(barcode);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveProductAssignment(ProductOptionGroupAssignment assignment) async {
    try {
      final model = ProductOptionGroupAssignmentModel(
        id: assignment.id,
        barcode: assignment.barcode,
        optionGroupId: assignment.optionGroupId,
        displayOrder: assignment.displayOrder,
      );
      await remoteDataSource.saveProductAssignment(model);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteProductAssignment(int id) async {
    try {
      await remoteDataSource.deleteProductAssignment(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // Not implemented yet
  @override
  Future<Either<Failure, List<OptionGroupPreset>>> getOptionGroupPresets() async => const Right([]);
  @override
  Future<Either<Failure, void>> saveOptionGroupPreset(OptionGroupPreset preset) async => const Right(null);
  @override
  Future<Either<Failure, void>> deleteOptionGroupPreset(int id) async => const Right(null);
  @override
  Future<Either<Failure, List<OptionGroupPresetGroup>>> getOptionGroupPresetGroups(int presetId) async =>
      const Right([]);
  @override
  Future<Either<Failure, void>> saveOptionGroupPresetGroup(OptionGroupPresetGroup groupPresetGroup) async =>
      const Right(null);
  @override
  Future<Either<Failure, void>> deleteOptionGroupPresetGroup(int id) async => const Right(null);
}
