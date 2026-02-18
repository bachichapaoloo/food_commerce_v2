import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/item.dart';
import '../../../domain/usecases/item_usecases.dart';

part 'item_event.dart';
part 'item_state.dart';

class ItemBloc extends Bloc<ItemEvent, ItemState> {
  final GetItems getItems;
  final SaveItem saveItem;
  final DeleteItem deleteItem;

  ItemBloc({required this.getItems, required this.saveItem, required this.deleteItem}) : super(ItemInitial()) {
    on<LoadItems>(_onLoadItems);
    on<SaveItemEvent>(_onSaveItem);
    on<DeleteItemEvent>(_onDeleteItem);
  }

  Future<void> _onLoadItems(LoadItems event, Emitter<ItemState> emit) async {
    emit(ItemLoading());
    final result = await getItems();
    result.fold((failure) => emit(ItemError(failure.message)), (items) => emit(ItemLoaded(items)));
  }

  Future<void> _onSaveItem(SaveItemEvent event, Emitter<ItemState> emit) async {
    emit(ItemLoading());
    final result = await saveItem(event.item);
    result.fold((failure) => emit(ItemError(failure.message)), (_) {
      add(LoadItems());
    });
  }

  Future<void> _onDeleteItem(DeleteItemEvent event, Emitter<ItemState> emit) async {
    emit(ItemLoading());
    final result = await deleteItem(event.id);
    result.fold((failure) => emit(ItemError(failure.message)), (_) {
      add(LoadItems());
    });
  }
}
