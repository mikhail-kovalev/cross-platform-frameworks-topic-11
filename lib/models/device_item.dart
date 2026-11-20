enum DeviceKind { smartphone, laptop, camera, headphones, watch }

class DeviceItem {
  const DeviceItem({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.imagePath,
    required this.kind,
    required this.features,
  });

  final int id;
  final String name;
  final String category;
  final String description;
  final String imagePath;
  final DeviceKind kind;
  final List<String> features;
}
