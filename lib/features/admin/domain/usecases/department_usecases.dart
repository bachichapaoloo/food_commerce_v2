import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/department.dart';
import '../repositories/admin_repository.dart';

class GetDepartments {
  final AdminRepository repository;

  GetDepartments(this.repository);

  Future<Either<Failure, List<Department>>> call() async {
    return await repository.getDepartments();
  }
}

class SaveDepartment {
  final AdminRepository repository;

  SaveDepartment(this.repository);

  Future<Either<Failure, void>> call(Department department) async {
    return await repository.saveDepartment(department);
  }
}

class DeleteDepartment {
  final AdminRepository repository;

  DeleteDepartment(this.repository);

  Future<Either<Failure, void>> call(int id) async {
    return await repository.deleteDepartment(id);
  }
}
