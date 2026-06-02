import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import '../models/geo_photo.dart';

class GeoGalleryScreen extends StatelessWidget {
  const GeoGalleryScreen({super.key});

  // Helper method to capture image + get current GPS coordinates
  Future<void> _captureGeoPhoto(BuildContext context) async {
    try {
      // 1. Request location permissions and fetch high-accuracy coordinates
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.deniedForever) return;
      }

      final Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // 2. Open device camera to snap a picture
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.camera);

      if (image == null) return; // User cancelled the camera action

      // 3. Bundle the pieces together and save directly to Hive
      final newPhoto = GeoPhoto(
        imagePath: image.path,
        latitude: position.latitude,
        longitude: position.longitude,
        dateTime: DateTime.now(),
      );

      final box = Hive.box<GeoPhoto>('photos');
      await box.add(newPhoto); // Saves to local disk instantly
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error capturing geo-photo: $e')));
    }
  }

  // TODO 3: Use url_launcher to open native Google Maps application or browser
  Future<void> _launchMap(BuildContext context, double lat, double lng) async {
    final String googleMapsUrl =
        'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
    final Uri uri = Uri.parse(googleMapsUrl);

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open external map system.'),
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error launching maps: $e')));
      }
    }
  }

  // TODO 4: Long-press dialog to safely delete data rows
  void _showDeleteDialog(BuildContext context, GeoPhoto photo) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Delete this photo?'),
          content: const Text(
            'This will permanently delete this geo-tagged photo from local storage.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                await photo
                    .delete(); // Removes itself directly from its associated Hive box!
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Geo-Tagged Gallery')),
      // FAB button to trigger hardware pipelines
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: () => _captureGeoPhoto(context),
        child: const Icon(Icons.add_a_photo, color: Colors.white),
      ),
      // TODO 1: ValueListenableBuilder listens directly to local file changes
      body: ValueListenableBuilder(
        valueListenable: Hive.box<GeoPhoto>('photos').listenable(),
        builder: (context, Box<GeoPhoto> box, _) {
          final photos = box.values.toList();

          // TODO 5: Empty state handling when no rows are detected
          if (photos.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.photo_library_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No photos yet — tap + to capture',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            );
          }

          // TODO 2: ListView.builder displaying beautiful material item cards
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: photos.length,
            itemBuilder: (context, index) {
              final photo = photos[index];
              final formattedDate = DateFormat(
                'yyyy-MM-dd HH:mm',
              ).format(photo.dateTime);

              return GestureDetector(
                onLongPress: () => _showDeleteDialog(context, photo),
                child: Card(
                  clipBehavior: Clip
                      .antiAlias, // Ensures internal components don't bleed out of margins
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Render image asset safely from physical path file location
                      Image.file(
                        File(photo.imagePath),
                        height: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 200,
                            color: Colors.grey[300],
                            child: const Center(
                              child: Icon(Icons.broken_image, size: 48),
                            ),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // TODO 2: Format lat / lng values bounded strictly to 4 decimal places
                                Text(
                                  'GPS: ${photo.latitude.toStringAsFixed(4)}, ${photo.longitude.toStringAsFixed(4)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                // TODO 2: Formatted DateTime display
                                Text(
                                  formattedDate,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            // TODO 2 & 3: Button calling url_launcher link maps pipeline
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.indigo,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () => _launchMap(
                                context,
                                photo.latitude,
                                photo.longitude,
                              ),
                              icon: const Icon(Icons.map, size: 16),
                              label: const Text('View on Map'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
