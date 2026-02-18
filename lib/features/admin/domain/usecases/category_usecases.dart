import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/category.dart';
import '../repositories/admin_repository.dart';

class GetCategories {
  final AdminRepository repository;

  GetCategories(this.repository);

  Future<Either<Failure, List<Category>>> call() async {
    return await repository.getCategories();
  }
}

class SaveCategory {
  final AdminRepository repository;

  SaveCategory(this.repository);

  Future<Either<Failure, void>> call(Category category) async {
    return await repository.saveCategory(category);
  }
}

class DeleteCategory {
  final AdminRepository repository;

  DeleteCategory(this.repository);

  Future<Either<Failure, void>> call(int id) async {
    return await repository.deleteCategory(id);
  }
}
