import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/category_model.dart';
import '../models/department_model.dart';
import '../models/item_model.dart';
import '../models/option_group_model.dart';
import '../models/option_value_model.dart';
import '../models/option_value_preset_model.dart';
import '../models/product_option_group_assignment_model.dart';

abstract class AdminRemoteDataSource {
  // Department
  Future<List<DepartmentModel>> getDepartments();
  Future<void> saveDepartment(DepartmentModel department);
  Future<void> deleteDepartment(int id);

  // Category
  Future<List<CategoryModel>> getCategories();
  Future<void> saveCategory(CategoryModel category);
  Future<void> deleteCategory(int id);

  // Item
  Future<List<ItemModel>> getItems();
  Future<void> saveItem(ItemModel item);
  Future<void> deleteItem(int id);

  // Option Value Presets
  Future<List<OptionValuePresetModel>> getOptionValuePresets();
  Future<void> saveOptionValuePreset(OptionValuePresetModel preset);
  Future<void> deleteOptionValuePreset(int id);

  // Option Groups
  Future<List<OptionGroupModel>> getOptionGroups();
  Future<void> saveOptionGroup(OptionGroupModel group);
  Future<void> deleteOptionGroup(int id);

  // Option Values
  Future<List<OptionValueModel>> getOptionValues();
  Future<void> saveOptionValue(OptionValueModel value);
  Future<void> deleteOptionValue(int id);

  // Product Assignments
  Future<List<ProductOptionGroupAssignmentModel>> getProductAssignments(String barcode);
  Future<void> saveProductAssignment(ProductOptionGroupAssignmentModel assignment);
  Future<void> deleteProductAssignment(int id);
}

class AdminRemoteDataSourceImpl implements AdminRemoteDataSource {
  final SupabaseClient supabaseClient;

  AdminRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<List<DepartmentModel>> getDepartments() async {
    final response = await supabaseClient.from('departments').select();
    return (response as List).map((e) => DepartmentModel.fromJson(e)).toList();
  }

  @override
  Future<void> saveDepartment(DepartmentModel department) async {
    final data = department.toJson();
    if (department.id == 0) {
      data.remove('id'); // Let DB auto-increment
      await supabaseClient.from('departments').insert(data);
    } else {
      await supabaseClient.from('departments').update(data).eq('id', department.id);
    }
  }

  @override
  Future<void> deleteDepartment(int id) async {
    await supabaseClient.from('departments').delete().eq('id', id);
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    final response = await supabaseClient.from('categories').select();
    return (response as List).map((e) => CategoryModel.fromJson(e)).toList();
  }

  @override
  Future<void> saveCategory(CategoryModel category) async {
    final data = category.toJson();
    if (category.id == 0) {
      data.remove('id');
      await supabaseClient.from('categories').insert(data);
    } else {
      await supabaseClient.from('categories').update(data).eq('id', category.id);
    }
  }

  @override
  Future<void> deleteCategory(int id) async {
    await supabaseClient.from('categories').delete().eq('id', id);
  }

  @override
  Future<List<ItemModel>> getItems() async {
    final response = await supabaseClient.from('items').select();
    return (response as List).map((e) => ItemModel.fromJson(e)).toList();
  }

  @override
  Future<void> saveItem(ItemModel item) async {
    final data = item.toJson();
    if (item.id == 0) {
      data.remove('id');
      await supabaseClient.from('items').insert(data);
    } else {
      await supabaseClient.from('items').update(data).eq('id', item.id);
    }
  }

  @override
  Future<void> deleteItem(int id) async {
    await supabaseClient.from('items').delete().eq('id', id);
  }

  @override
  Future<List<OptionValuePresetModel>> getOptionValuePresets() async {
    final response = await supabaseClient.from('option_value_presets').select();
    return (response as List).map((e) => OptionValuePresetModel.fromJson(e)).toList();
  }

  @override
  Future<void> saveOptionValuePreset(OptionValuePresetModel preset) async {
    final data = preset.toJson();
    if (preset.id == 0) {
      data.remove('id');
      await supabaseClient.from('option_value_presets').insert(data);
    } else {
      await supabaseClient.from('option_value_presets').update(data).eq('id', preset.id);
    }
  }

  @override
  Future<void> deleteOptionValuePreset(int id) async {
    await supabaseClient.from('option_value_presets').delete().eq('id', id);
  }

  @override
  Future<List<OptionGroupModel>> getOptionGroups() async {
    final response = await supabaseClient.from('option_groups').select();
    return (response as List).map((e) => OptionGroupModel.fromJson(e)).toList();
  }

  @override
  Future<void> saveOptionGroup(OptionGroupModel group) async {
    final data = group.toJson();
    if (group.id == 0) {
      data.remove('id');
      await supabaseClient.from('option_groups').insert(data);
    } else {
      await supabaseClient.from('option_groups').update(data).eq('id', group.id);
    }
  }

  @override
  Future<void> deleteOptionGroup(int id) async {
    await supabaseClient.from('option_groups').delete().eq('id', id);
  }

  @override
  Future<List<OptionValueModel>> getOptionValues() async {
    final response = await supabaseClient.from('option_values').select();
    return (response as List).map((e) => OptionValueModel.fromJson(e)).toList();
  }

  @override
  Future<void> saveOptionValue(OptionValueModel value) async {
    final data = value.toJson();
    if (value.id == 0) {
      data.remove('id');
      await supabaseClient.from('option_values').insert(data);
    } else {
      await supabaseClient.from('option_values').update(data).eq('id', value.id);
    }
  }

  @override
  Future<void> deleteOptionValue(int id) async {
    await supabaseClient.from('option_values').delete().eq('id', id);
  }

  @override
  Future<List<ProductOptionGroupAssignmentModel>> getProductAssignments(String barcode) async {
    final response = await supabaseClient.from('product_option_group_assignments').select().eq('barcode', barcode);
    return (response as List).map((e) => ProductOptionGroupAssignmentModel.fromJson(e)).toList();
  }

  @override
  Future<void> saveProductAssignment(ProductOptionGroupAssignmentModel assignment) async {
    final data = assignment.toJson();
    if (assignment.id == 0) {
      data.remove('id');
      await supabaseClient.from('product_option_group_assignments').insert(data);
    } else {
      await supabaseClient.from('product_option_group_assignments').update(data).eq('id', assignment.id);
    }
  }

  @override
  Future<void> deleteProductAssignment(int id) async {
    await supabaseClient.from('product_option_group_assignments').delete().eq('id', id);
  }
}
