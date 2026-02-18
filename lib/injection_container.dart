import 'package:food_commerce_v2/features/auth/domain/usecases/get_current_user.dart';
import 'package:food_commerce_v2/features/auth/domain/usecases/logout_user.dart';
import 'package:food_commerce_v2/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:food_commerce_v2/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:food_commerce_v2/features/menu/data/datasources/menu_remote_data_source.dart';
import 'package:food_commerce_v2/features/menu/data/repositories/menu_repository_impl.dart';
import 'package:food_commerce_v2/features/menu/domain/repositories/menu_repository.dart';
import 'package:food_commerce_v2/features/menu/domain/usecases/get_menu.dart';
import 'package:food_commerce_v2/features/menu/presentation/bloc/menu_bloc.dart';
import 'package:food_commerce_v2/features/order/data/datasources/order_remote_data_source.dart';
import 'package:food_commerce_v2/features/order/data/repositories/order_repository_impl.dart';
import 'package:food_commerce_v2/features/order/domain/repositories/order_repository.dart';
import 'package:food_commerce_v2/features/order/domain/usecases/get_orders.dart';
import 'package:food_commerce_v2/features/order/domain/usecases/place_order.dart';
import 'package:food_commerce_v2/features/order/presentation/bloc/order_bloc.dart';

import 'features/admin/data/datasources/admin_remote_data_source.dart';
import 'features/admin/data/repositories/admin_repository_impl.dart';
import 'features/admin/domain/repositories/admin_repository.dart';
import 'features/admin/domain/usecases/category_usecases.dart' as admin_cat;
import 'features/admin/domain/usecases/department_usecases.dart';
import 'features/admin/domain/usecases/item_usecases.dart';
import 'features/admin/domain/usecases/option_usecases.dart';
import 'features/admin/presentation/bloc/category/category_bloc.dart';
import 'features/admin/presentation/bloc/department/department_bloc.dart';
import 'features/admin/presentation/bloc/item/item_bloc.dart';
import 'features/admin/presentation/bloc/option/option_bloc.dart';

import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/constants/constants.dart'; // Create a file for your URL/Keys
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_user.dart';
import 'features/auth/domain/usecases/register_user.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ! Features - Auth
  await Supabase.initialize(
    url: AppConstants.supabaseUrl, // Uses the constant
    anonKey: AppConstants.supabaseAnonKey, // Uses the constant
  );

  // Bloc
  sl.registerFactory(
    () => AuthBloc(loginUser: sl(), registerUser: sl(), getCurrentUser: sl(), logoutUser: sl(), signInWithGoogle: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => RegisterUser(sl()));
  sl.registerLazySingleton(() => GetCurrentUser(sl()));
  sl.registerLazySingleton(() => LogoutUser(sl()));

  // Feature - Menu
  sl.registerFactory(() => MenuBloc(getCategories: sl(), getProducts: sl()));
  sl.registerLazySingleton(() => GetCategories(sl()));
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton<MenuRepository>(() => MenuRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<MenuRemoteDataSource>(() => MenuRemoteDataSourceImpl(supabaseClient: sl()));

  // Feature - Cart
  sl.registerFactory(() => CartBloc());

  // Featuer - Order
  sl.registerFactory(() => OrderBloc(placeOrder: sl(), getOrders: sl()));
  sl.registerLazySingleton(() => PlaceOrder(sl()));
  sl.registerLazySingleton(() => GetOrders(sl()));
  sl.registerLazySingleton<OrderRepository>(() => OrderRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<OrderRemoteDataSource>(() => OrderRemoteDataSourceImpl(supabaseClient: sl()));

  // Repository and authentication
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton(() => SignInWithGoogle(sl()));

  // Feature - Admin
  // Blocs
  sl.registerFactory(() => DepartmentBloc(getDepartments: sl(), saveDepartment: sl(), deleteDepartment: sl()));
  sl.registerFactory(() => CategoryBloc(getCategories: sl(), saveCategory: sl(), deleteCategory: sl()));
  sl.registerFactory(() => ItemBloc(getItems: sl(), saveItem: sl(), deleteItem: sl()));
  sl.registerFactory(
    () => OptionBloc(
      getOptionValuePresets: sl(),
      saveOptionValuePreset: sl(),
      deleteOptionValuePreset: sl(),
      getOptionGroups: sl(),
      saveOptionGroup: sl(),
      deleteOptionGroup: sl(),
      getOptionValues: sl(),
      saveOptionValue: sl(),
      deleteOptionValue: sl(),
      getOptionGroupPresets: sl(),
      saveOptionGroupPreset: sl(),
      deleteOptionGroupPreset: sl(),
      getOptionGroupPresetGroups: sl(),
      saveOptionGroupPresetGroup: sl(),
      deleteOptionGroupPresetGroup: sl(),
      getProductAssignments: sl(),
      saveProductAssignment: sl(),
      deleteProductAssignment: sl(),
    ),
  );

  // Data Source
  sl.registerLazySingleton<AdminRemoteDataSource>(() => AdminRemoteDataSourceImpl(supabaseClient: sl()));

  // Repository
  sl.registerLazySingleton<AdminRepository>(() => AdminRepositoryImpl(remoteDataSource: sl()));

  // Use Cases - Department
  sl.registerLazySingleton(() => GetDepartments(sl()));
  sl.registerLazySingleton(() => SaveDepartment(sl()));
  sl.registerLazySingleton(() => DeleteDepartment(sl()));

  // Use Cases - Category
  sl.registerLazySingleton(() => admin_cat.GetCategories(sl()));
  sl.registerLazySingleton(() => admin_cat.SaveCategory(sl()));
  sl.registerLazySingleton(() => admin_cat.DeleteCategory(sl()));

  // Use Cases - Item
  sl.registerLazySingleton(() => GetItems(sl()));
  sl.registerLazySingleton(() => SaveItem(sl()));
  sl.registerLazySingleton(() => DeleteItem(sl()));

  // Use Cases - Options
  // Presets
  sl.registerLazySingleton(() => GetOptionValuePresets(sl()));
  sl.registerLazySingleton(() => SaveOptionValuePreset(sl()));
  sl.registerLazySingleton(() => DeleteOptionValuePreset(sl()));
  // Groups
  sl.registerLazySingleton(() => GetOptionGroups(sl()));
  sl.registerLazySingleton(() => SaveOptionGroup(sl()));
  sl.registerLazySingleton(() => DeleteOptionGroup(sl()));
  // Values
  sl.registerLazySingleton(() => GetOptionValues(sl()));
  sl.registerLazySingleton(() => SaveOptionValue(sl()));
  sl.registerLazySingleton(() => DeleteOptionValue(sl()));
  // Group Presets
  sl.registerLazySingleton(() => GetOptionGroupPresets(sl()));
  sl.registerLazySingleton(() => SaveOptionGroupPreset(sl()));
  sl.registerLazySingleton(() => DeleteOptionGroupPreset(sl()));
  // Group Preset Groups
  sl.registerLazySingleton(() => GetOptionGroupPresetGroups(sl()));
  sl.registerLazySingleton(() => SaveOptionGroupPresetGroup(sl()));
  sl.registerLazySingleton(() => DeleteOptionGroupPresetGroup(sl()));
  // Product Assignments
  sl.registerLazySingleton(() => GetProductAssignments(sl()));
  sl.registerLazySingleton(() => SaveProductAssignment(sl()));
  sl.registerLazySingleton(() => DeleteProductAssignment(sl()));

  // Data Source
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(supabaseClient: sl()));
  sl.registerLazySingleton(() => Supabase.instance.client);
}
