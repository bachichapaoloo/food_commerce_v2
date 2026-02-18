part of 'department_bloc.dart';

abstract class DepartmentEvent extends Equatable {
  const DepartmentEvent();
  @override
  List<Object?> get props => [];
}

class LoadDepartments extends DepartmentEvent {}

class SaveDepartmentEvent extends DepartmentEvent {
  final Department department;
  const SaveDepartmentEvent(this.department);
  @override
  List<Object?> get props => [department];
}

class DeleteDepartmentEvent extends DepartmentEvent {
  final int id;
  const DeleteDepartmentEvent(this.id);
  @override
  List<Object?> get props => [id];
}
