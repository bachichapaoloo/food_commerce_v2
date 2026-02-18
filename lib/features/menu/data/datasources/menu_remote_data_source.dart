import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../../core/error/exceptions.dart';
import '../models/product_model.dart';

abstract class MenuRemoteDataSource {
  Future<List<CategoryModel>> getCategories();
  Future<List<ProductModel>> getProducts({int? categoryId});
}

class MenuRemoteDataSourceImpl implements MenuRemoteDataSource {
  final SupabaseClient supabaseClient;

  MenuRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      final data = await supabaseClient.from('categories').select();
      return (data as List).map((json) => CategoryModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ProductModel>> getProducts({int? categoryId}) async {
    try {
      // Updated to use 'items' table
      var query = supabaseClient.from('items').select();

      if (categoryId != null) {
        query = query.eq('category_id', categoryId);
      }

      final data = await query;
      return (data as List).map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
