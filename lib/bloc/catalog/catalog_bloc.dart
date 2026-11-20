import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../models/catalog_repository.dart';
import '../../models/device_item.dart';

part 'catalog_event.dart';
part 'catalog_state.dart';

@injectable
class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  CatalogBloc(this._repository) : super(const CatalogInitial()) {
    on<LoadCatalog>(_onLoad);
  }

  final CatalogRepository _repository;

  Future<void> _onLoad(LoadCatalog event, Emitter<CatalogState> emit) async {
    if (state is CatalogLoading) return;

    emit(const CatalogLoading());
    try {
      final devices = await _repository.fetchDevices();
      emit(CatalogLoaded(devices));
    } on Exception {
      emit(const CatalogError('Не удалось загрузить каталог'));
    }
  }
}
