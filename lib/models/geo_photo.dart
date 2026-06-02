import 'package:hive/hive.dart';

part 'geo_photo.g.dart';

@HiveType(typeId: 2)
class GeoPhoto extends HiveObject {
  @HiveField(0)
  late String imagePath;

  @HiveField(1)
  late double latitude;

  @HiveField(2)
  late double longitude;

  @HiveField(3)
  late DateTime dateTime;

  GeoPhoto({
    required this.imagePath,
    required this.latitude,
    required this.longitude,
    required this.dateTime,
  });
}