import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:path_provider/path_provider.dart';

class Ex3SelfieScreen extends StatefulWidget {
  const Ex3SelfieScreen({super.key});

  @override
  State<Ex3SelfieScreen> createState() => _Ex3SelfieScreenState();
}

class _Ex3SelfieScreenState extends State<Ex3SelfieScreen> {
  CameraController? _controller;
  String? _capturedPath;
  bool _isInitializing = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _setupSelfieCamera();
  }

  // Helper method to handle the async loading chain from initState
  Future<void> _setupSelfieCamera() async {
    try {
      // TODO 1: In initState, find FRONT lens from availableCameras()
      final cameras = await availableCameras();
      
      CameraDescription? frontCamera;
      for (var camera in cameras) {
        if (camera.lensDirection == CameraLensDirection.front) {
          frontCamera = camera;
          break;
        }
      }

      // Fallback to any available camera if no distinct front lens exists
      frontCamera ??= cameras.isNotEmpty ? cameras.first : null;

      if (frontCamera == null) {
        setState(() {
          _errorMessage = 'No camera sensors detected on this device.';
          _isInitializing = false;
        });
        return;
      }

      // TODO 2: Init controller with ResolutionPreset.medium
      _controller = CameraController(
        frontCamera,
        ResolutionPreset.medium,
        enableAudio: false, // Disabling audio recording for basic selfie capture
      );

      await _controller!.initialize();
    } catch (e) {
      _errorMessage = 'Camera initialization failed: $e';
    } finally {
      if (mounted) {
        setState(() {
          _isInitializing = false;
        });
      }
    }
  }

  // Action method triggered by the shutter button
  Future<void> _takeSelfie() async {
    if (_controller == null || !_controller!.value.isInitialized) return;

    try {
      final XFile photo = await _controller!.takePicture();
      setState(() {
        _capturedPath = photo.path;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to snap picture: $e')),
      );
    }
  }

  // TODO 4: On Save, copy file to docs dir and Navigator.pop with path
  Future<void> _saveSelfie() async {
    if (_capturedPath == null) return;

    try {
      final File temporaryFile = File(_capturedPath!);
      
      // Access the permanent sandboxed application storage folder
      final Directory docDirectory = await getApplicationDocumentsDirectory();
      
      // Formulate a distinct image name timestamp to avoid rewriting assets
      final String fineName = 'selfie_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final String destinationPath = '${docDirectory.path}/$fineName';

      // Duplicate the image from the transient cache to your permanent system folder
      await temporaryFile.copy(destinationPath);

      if (mounted) {
        // Return back to the home view passing along the exact absolute location path
        Navigator.pop(context, destinationPath);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to persist image save: $e')),
      );
    }
  }

  // TODO 5: Dispose controller properly
  @override
  void dispose() {
    // Explicitly shut down hardware access lines to avoid active OS locks or drains
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Selfie Camera')),
      backgroundColor: Colors.black,
      body: _buildMainBody(),
    );
  }

  // TODO 3: Build logic to switch between live preview vs snapshot display state
  Widget _buildMainBody() {
    if (_isInitializing) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    if (_errorMessage.isNotEmpty) {
      return Center(
        child: Text(_errorMessage, style: const TextStyle(color: Colors.white)),
      );
    }

    // State routing conditional chain
    if (_capturedPath == null) {
      // Camera Preview mode active
      return Stack(
        fit: StackFit.expand,
        children: [
          Center(child: CameraPreview(_controller!)),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32.0),
              child: FloatingActionButton(
                backgroundColor: Colors.white,
                onPressed: _takeSelfie,
                child: const Icon(Icons.camera_alt, color: Colors.black),
              ),
            ),
          )
        ],
      );
    } else {
      // Photo Review state active
      return Stack(
        fit: StackFit.expand,
        children: [
          Center(child: Image.file(File(_capturedPath!), fit: BoxFit.contain)),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              color: Colors.black45,
              padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.white)),
                    onPressed: () => setState(() => _capturedPath = null),
                    icon: const Icon(Icons.refresh, color: Colors.white),
                    label: const Text('Retake', style: TextStyle(color: Colors.white)),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                    onPressed: _saveSelfie,
                    icon: const Icon(Icons.check, color: Colors.white),
                    label: const Text('Save Photo', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          )
        ],
      );
    }
  }
}