import 'dart:io';

import 'package:cross_platform_frameworks/bloc/catalog/catalog_bloc.dart';
import 'package:cross_platform_frameworks/data/device_database.dart';
import 'package:cross_platform_frameworks/data/drift_catalog_repository.dart';
import 'package:cross_platform_frameworks/di/di.dart';
import 'package:cross_platform_frameworks/models/catalog_repository.dart';
import 'package:cross_platform_frameworks/models/device_item.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

void main() {
  test(
    'SQLite заполняется один раз и хранит записи между открытиями',
    () async {
      final directory = await Directory.systemTemp.createTemp('pr8_catalog_');
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/catalog.sqlite');

      final first = AppDatabase.forTesting(NativeDatabase(file));
      try {
        final devices = await DriftCatalogRepository(first).fetchDevices();
        expect(devices.map((item) => item.id), [1, 2, 3, 4, 5]);
        expect(devices.first.name, 'Смартфон');
        expect(devices.first.kind, DeviceKind.smartphone);
        expect(devices.first.imagePath, 'assets/images/smartphone.png');
        expect(devices.first.features, contains('GPS-навигация'));
        await (first.update(first.devices)..where((row) => row.id.equals(1)))
            .write(const DevicesCompanion(name: Value('Тестовая запись')));
      } finally {
        await first.close();
      }

      final reopened = AppDatabase.forTesting(NativeDatabase(file));
      try {
        final devices = await DriftCatalogRepository(reopened).fetchDevices();
        expect(devices, hasLength(5));
        expect(devices.first.name, 'Тестовая запись');
      } finally {
        await reopened.close();
      }
    },
  );

  test(
    'DI предоставляет общие базу и репозиторий, создаёт новые блоки',
    () async {
      final container = GetIt.asNewInstance();
      setupDI(container);
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      container.pushNewScope(
        init: (scope) => scope.registerSingleton<AppDatabase>(database),
      );
      addTearDown(database.close);
      addTearDown(container.reset);

      expect(container<AppDatabase>(), same(database));
      expect(
        container<CatalogRepository>(),
        same(container<CatalogRepository>()),
      );
      final first = container<CatalogBloc>();
      final second = container<CatalogBloc>();
      addTearDown(first.close);
      addTearDown(second.close);
      expect(first, isNot(same(second)));

      final loaded = first.stream.firstWhere((state) => state is CatalogLoaded);
      first.add(const LoadCatalog());
      expect((await loaded as CatalogLoaded).devices, hasLength(5));
      expect(second.state, isA<CatalogInitial>());
    },
  );
}
