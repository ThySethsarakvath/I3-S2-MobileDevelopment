import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class Ex4CompassScreen extends StatefulWidget {
  const Ex4CompassScreen({super.key});

  @override
  State<Ex4CompassScreen> createState() => _CompassScreenState();
}

class _CompassScreenState extends State<Ex4CompassScreen> {
  double _heading = 0; // Direction tracking in radians
  StreamSubscription? _sub;

  // TODO 5: Variables to track time differentials for throttling
  // 20 FPS max means 1 frame update every (1000ms / 20) = 50 milliseconds.
  DateTime _lastUpdateTime = DateTime.fromMillisecondsSinceEpoch(0);
  static const Duration _throttleInterval = Duration(milliseconds: 50);

  @override
  void initState() {
    super.initState();
    _initMagnetometerSubscription();
  }

  void _initMagnetometerSubscription() {
    // TODO 1: Subscribe to magnetometerEventStream() in initState
    _sub = magnetometerEventStream().listen((MagnetometerEvent event) {
      final now = DateTime.now();

      // TODO 5: Check elapsed time to throttle stream emission rate below 20 FPS
      if (now.difference(_lastUpdateTime) >= _throttleInterval) {
        // Calculate heading in radians using the formula provided
        final double heading = math.atan2(event.y, event.x);

        if (mounted) {
          setState(() {
            _heading = heading;
            _lastUpdateTime = now; // Update the execution lock window mark
          });
        }
      }
    });
  }

  // TODO 4: Cancel subscription in dispose()
  @override
  void dispose() {
    // Crucial step: close connection pipelines to prevent active memory or processor background leakage
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO 3: Convert the absolute radian angle value to human-readable heading degrees
    // We add 360 and apply modulo 360 to guarantee a uniform compass window readout between 0° and 359°
    double degrees = (_heading * 180 / math.pi);
    double normalizedDegrees = (degrees + 360) % 360;

    return Scaffold(
      appBar: AppBar(title: const Text('Live Sensor Compass')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${normalizedDegrees.toStringAsFixed(0)}°',
              style: const TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
                fontFamily: 'Courier', // Using fixed-width font prevents text shifting layout stutter
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _getCardinalDirection(normalizedDegrees),
              style: TextStyle(
                fontSize: 24,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 48),
            // TODO 2: Transform.rotate(angle: -_heading) wrapping an arrow Icon
            Transform.rotate(
              angle: -_heading,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer static layout dial framework
                  Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.teal.withOpacity(0.3), width: 4),
                    ),
                  ),
                  // Dynamic pointing dial element
                  const Icon(
                    Icons.navigation_rounded,
                    size: 140,
                    color: Colors.teal,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Optional clear-text parsing utility helper to expand on lab requirements
  String _getCardinalDirection(double degrees) {
    if (degrees >= 337.5 || degrees < 22.5) return 'North (N)';
    if (degrees >= 22.5 && degrees < 67.5) return 'North-East (NE)';
    if (degrees >= 67.5 && degrees < 112.5) return 'East (E)';
    if (degrees >= 112.5 && degrees < 157.5) return 'South-East (SE)';
    if (degrees >= 157.5 && degrees < 202.5) return 'South (S)';
    if (degrees >= 202.5 && degrees < 247.5) return 'South-West (SW)';
    if (degrees >= 247.5 && degrees < 292.5) return 'West (W)';
    return 'North-West (NW)';
  }
}