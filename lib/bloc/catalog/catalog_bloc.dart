import 'package:flutter_bloc/flutter_bloc.dart';

import '../../mock/catalog_devices.dart';
import '../../models/device_item.dart';

part 'catalog_event.dart';
part 'catalog_state.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  CatalogBloc({Future<List<DeviceItem>> Function()? loadDevices})
    : _loadDevices = loadDevices ?? _loadLocalDevices,
      super(const CatalogInitial()) {
    on<LoadCatalog>(_onLoad);
  }

  final Future<List<DeviceItem>> Function() _loadDevices;

  static Future<List<DeviceItem>> _loadLocalDevices() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return catalogDevices;
  }

  Future<void> _onLoad(LoadCatalog event, Emitter<CatalogState> emit) async {
    if (state is CatalogLoading) return;

    emit(const CatalogLoading());
    try {
      final devices = await _loadDevices();
      emit(CatalogLoaded(devices));
    } on Exception {
      emit(const CatalogError('Не удалось загрузить каталог'));
    }
  }
}
