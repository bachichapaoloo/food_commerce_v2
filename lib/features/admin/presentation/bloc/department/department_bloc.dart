import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/department.dart';
import '../../../domain/usecases/department_usecases.dart';

part 'department_event.dart';
part 'department_state.dart';

class DepartmentBloc extends Bloc<DepartmentEvent, DepartmentState> {
  final GetDepartments getDepartments;
  final SaveDepartment saveDepartment;
  final DeleteDepartment deleteDepartment;

  DepartmentBloc({required this.getDepartments, required this.saveDepartment, required this.deleteDepartment})
    : super(DepartmentInitial()) {
    on<LoadDepartments>(_onLoadDepartments);
    on<SaveDepartmentEvent>(_onSaveDepartment);
    on<DeleteDepartmentEvent>(_onDeleteDepartment);
  }

  Future<void> _onLoadDepartments(LoadDepartments event, Emitter<DepartmentState> emit) async {
    emit(DepartmentLoading());
    final result = await getDepartments();
    result.fold(
      (failure) => emit(DepartmentError(failure.message)),
      (departments) => emit(DepartmentLoaded(departments)),
    );
  }

  Future<void> _onSaveDepartment(SaveDepartmentEvent event, Emitter<DepartmentState> emit) async {
    emit(DepartmentLoading());
    final result = await saveDepartment(event.department);
    result.fold((failure) => emit(DepartmentError(failure.message)), (_) {
      add(LoadDepartments()); // Reload
    });
  }

  Future<void> _onDeleteDepartment(DeleteDepartmentEvent event, Emitter<DepartmentState> emit) async {
    emit(DepartmentLoading());
    final result = await deleteDepartment(event.id);
    result.fold((failure) => emit(DepartmentError(failure.message)), (_) {
      add(LoadDepartments()); // Reload
    });
  }
}
