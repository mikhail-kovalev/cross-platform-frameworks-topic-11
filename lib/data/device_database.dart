import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

import '../models/device_item.dart';

part 'device_database.g.dart';
part 'device_seed.dart';

@DataClassName('DeviceRow')
class Devices extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  TextColumn get description => text()();
  TextColumn get imagePath => text()();
  TextColumn get kind => textEnum<DeviceKind>()();
  TextColumn get features => text().map(const _FeaturesConverter())();
}

class _FeaturesConverter extends TypeConverter<List<String>, String> {
  const _FeaturesConverter();

  @override
  List<String> fromSql(String fromDb) =>
      List<String>.unmodifiable((jsonDecode(fromDb) as List).cast<String>());

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

@lazySingleton
@DriftDatabase(tables: [Devices])
class AppDatabase extends _$AppDatabase {
  AppDatabase()
    : super(
        driftDatabase(
          name: 'electronic_devices',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ),
      );

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => transaction(() async {
      await migrator.createAll();
      await batch((batch) => batch.insertAll(devices, _initialDevices));
    }),
  );
}
