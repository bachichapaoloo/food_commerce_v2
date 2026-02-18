import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/item.dart';
import '../repositories/admin_repository.dart';

class GetItems {
  final AdminRepository repository;

  GetItems(this.repository);

  Future<Either<Failure, List<Item>>> call() async {
    return await repository.getItems();
  }
}

class SaveItem {
  final AdminRepository repository;

  SaveItem(this.repository);

  Future<Either<Failure, void>> call(Item item) async {
    return await repository.saveItem(item);
  }
}

class DeleteItem {
  final AdminRepository repository;

  DeleteItem(this.repository);

  Future<Either<Failure, void>> call(int id) async {
    return await repository.deleteItem(id);
  }
}
