import 'package:cross_platform_frameworks/data/device_database.dart';
import 'package:cross_platform_frameworks/data/drift_catalog_repository.dart';
import 'package:cross_platform_frameworks/di/di.dart';
import 'package:cross_platform_frameworks/models/catalog_repository.dart';
import 'package:cross_platform_frameworks/models/device_item.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

class TestCatalogRepository implements CatalogRepository {
  TestCatalogRepository(this._load);

  final Future<List<DeviceItem>> Function() _load;

  @override
  Future<List<DeviceItem>> fetchDevices() => _load();
}

void configureCatalogForWidgetTests() {
  late List<DeviceItem> devices;
  setUpAll(() async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    try {
      devices = await DriftCatalogRepository(db).fetchDevices();
    } finally {
      await db.close();
    }
  });
  setUp(() {
    setupDI();
    getIt.pushNewScope(
      init: (scope) => scope.registerSingleton<CatalogRepository>(
        TestCatalogRepository(() async => devices),
      ),
    );
  });
  tearDown(() => getIt.reset());
}
