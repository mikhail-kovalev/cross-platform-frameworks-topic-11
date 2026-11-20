import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/catalog/catalog_bloc.dart';
import '../models/device_item.dart';
import '../routes.dart';
import '../widgets/app_navigation_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ЭЛЕКТРОННЫЕ УСТРОЙСТВА',
          style: TextStyle(fontFamily: 'DeviceDisplay', fontSize: 18),
        ),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, state) => switch (state) {
          CatalogInitial() => const Center(
            child: Text('Каталог ещё не загружен'),
          ),
          CatalogLoading() => const Center(
            child: CircularProgressIndicator(
              semanticsLabel: 'Загрузка каталога',
            ),
          ),
          CatalogLoaded(:final devices) => _CatalogContent(devices: devices),
          CatalogError(:final message) => Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () =>
                        context.read<CatalogBloc>().add(const LoadCatalog()),
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            ),
          ),
        },
      ),
      bottomNavigationBar: const AppNavigationBar(selectedIndex: 0),
    );
  }
}

class _CatalogContent extends StatelessWidget {
  const _CatalogContent({required this.devices});

  final List<DeviceItem> devices;

  static bool get desktopOrWeb =>
      kIsWeb ||
      {
        TargetPlatform.windows,
        TargetPlatform.macOS,
        TargetPlatform.linux,
      }.contains(defaultTargetPlatform);

  Widget _deviceCard(BuildContext context, int index) {
    final device = devices[index];
    final icon = switch (device.kind) {
      DeviceKind.smartphone => Icons.smartphone,
      DeviceKind.laptop => Icons.laptop_mac,
      DeviceKind.camera => Icons.photo_camera_outlined,
      DeviceKind.headphones => Icons.headphones,
      DeviceKind.watch => Icons.watch_outlined,
    };
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      child: ListTile(
        key: ValueKey('device-card-$index'),
        leading: Icon(icon, color: Colors.blue.shade700),
        title: Text(device.name),
        subtitle: Text('${device.category}. ${device.description}'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () =>
            Navigator.pushNamed(context, Routes.detail, arguments: device),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (devices.isEmpty) {
      return const Center(child: Text('В каталоге пока нет устройств'));
    }
    final gap = desktopOrWeb ? 24.0 : 12.0;
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth > 600;
        return ListView(
          key: const Key('vertical-device-list'),
          padding: EdgeInsets.symmetric(
            horizontal: wide ? 32 : 16,
            vertical: gap,
          ),
          children: [
            const Text(
              'Каталог электронных устройств',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'DeviceDisplay',
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: gap),
            const Text(
              'Выберите устройство, чтобы узнать о нём подробнее.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, height: 1.35),
            ),
            SizedBox(height: gap),
            SizedBox(
              height: 190,
              child: ListView.separated(
                key: const Key('horizontal-image-list'),
                scrollDirection: Axis.horizontal,
                itemCount: devices.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final device = devices[index];
                  return SizedBox(
                    width: 230,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(
                        device.imagePath,
                        fit: BoxFit.cover,
                        semanticLabel: device.name,
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: gap),
            const Text(
              'Список устройств',
              style: TextStyle(
                fontFamily: 'DeviceDisplay',
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: gap),
            if (wide)
              GridView.builder(
                key: const Key('device-grid'),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: devices.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: gap,
                  crossAxisSpacing: 16,
                  mainAxisExtent:
                      160 * MediaQuery.textScalerOf(context).scale(1),
                ),
                itemBuilder: _deviceCard,
              )
            else
              Column(
                key: const Key('device-column'),
                children: [
                  for (var index = 0; index < devices.length; index++) ...[
                    _deviceCard(context, index),
                    if (index < devices.length - 1) SizedBox(height: gap),
                  ],
                ],
              ),
            SizedBox(height: gap),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black54),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_outline, size: 34),
                  SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      'Ковалев М.М.   ИКБО-62-23',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
