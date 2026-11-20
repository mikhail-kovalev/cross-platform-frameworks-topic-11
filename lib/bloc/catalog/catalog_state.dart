part of 'catalog_bloc.dart';

sealed class CatalogState {
  const CatalogState();
}

final class CatalogInitial extends CatalogState {
  const CatalogInitial();
}

final class CatalogLoading extends CatalogState {
  const CatalogLoading();
}

final class CatalogLoaded extends CatalogState {
  CatalogLoaded(List<DeviceItem> devices)
    : devices = List<DeviceItem>.unmodifiable(devices);

  final List<DeviceItem> devices;
}

final class CatalogError extends CatalogState {
  const CatalogError(this.message);

  final String message;
}
