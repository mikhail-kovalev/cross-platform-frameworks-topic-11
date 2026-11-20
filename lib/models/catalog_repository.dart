import 'device_item.dart';

abstract interface class CatalogRepository {
  Future<List<DeviceItem>> fetchDevices();
}
