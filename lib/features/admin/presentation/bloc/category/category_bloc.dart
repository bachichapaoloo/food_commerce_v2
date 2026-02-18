import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/category.dart';
import '../../../domain/usecases/category_usecases.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final GetCategories getCategories;
  final SaveCategory saveCategory;
  final DeleteCategory deleteCategory;

  CategoryBloc({required this.getCategories, required this.saveCategory, required this.deleteCategory})
    : super(CategoryInitial()) {
    on<LoadCategories>(_onLoadCategories);
    on<SaveCategoryEvent>(_onSaveCategory);
    on<DeleteCategoryEvent>(_onDeleteCategory);
  }

  Future<void> _onLoadCategories(LoadCategories event, Emitter<CategoryState> emit) async {
    emit(CategoryLoading());
    final result = await getCategories();
    result.fold((failure) => emit(CategoryError(failure.message)), (categories) => emit(CategoryLoaded(categories)));
  }

  Future<void> _onSaveCategory(SaveCategoryEvent event, Emitter<CategoryState> emit) async {
    emit(CategoryLoading());
    final result = await saveCategory(event.category);
    result.fold((failure) => emit(CategoryError(failure.message)), (_) {
      add(LoadCategories());
    });
  }

  Future<void> _onDeleteCategory(DeleteCategoryEvent event, Emitter<CategoryState> emit) async {
    emit(CategoryLoading());
    final result = await deleteCategory(event.id);
    result.fold((failure) => emit(CategoryError(failure.message)), (_) {
      add(LoadCategories());
    });
  }
}
