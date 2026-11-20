import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../models/catalog_repository.dart';
import '../models/device_item.dart';
import 'device_database.dart';

@LazySingleton(as: CatalogRepository)
class DriftCatalogRepository implements CatalogRepository {
  DriftCatalogRepository(this._db);

  final AppDatabase _db;

  @override
  Future<List<DeviceItem>> fetchDevices() async {
    final query = _db.select(_db.devices)
      ..orderBy([(table) => OrderingTerm.asc(table.id)]);
    final rows = await query.get();
    return rows.map(_toDeviceItem).toList(growable: false);
  }

  DeviceItem _toDeviceItem(DeviceRow row) => DeviceItem(
    id: row.id,
    name: row.name,
    category: row.category,
    description: row.description,
    imagePath: row.imagePath,
    kind: row.kind,
    features: row.features,
  );
}
