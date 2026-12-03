import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

/// Zoom controls for the map (plus/minus buttons).
class MapZoomControls extends StatelessWidget {
  final MapController controller;

  const MapZoomControls({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 10,
      bottom: 10,
      child: Column(
        children: [
          _mapControlButton(
            icon: Icons.add, 
            onPressed: () => controller.move(controller.camera.center, controller.camera.zoom + 1),
          ),
          const SizedBox(height: 1),
          _mapControlButton(
            icon: Icons.remove, 
            onPressed: () => controller.move(controller.camera.center, controller.camera.zoom - 1),
          ),
        ],
      ),
    );
  }
}

/// Compass widget that shows map rotation and resets it on tap.
class MapCompass extends StatelessWidget {
  final MapController controller;
  final bool isMapCreated;

  const MapCompass({super.key, required this.controller, required this.isMapCreated});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 10,
      top: 10,
      child: StreamBuilder(
        stream: controller.mapEventStream,
        builder: (context, snapshot) {
          final rotation = isMapCreated ? controller.camera.rotation : 0.0;
          return GestureDetector(
            onTap: () => controller.rotate(0),
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Colors.white, 
                shape: BoxShape.circle, 
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))],
              ),
              child: Transform.rotate(
                angle: -rotation,
                child: const Icon(Icons.navigation, color: Colors.red, size: 24),
              ),
            ),
          );
        }
      ),
    );
  }
}

/// Camera controls for rotating and resetting the map view.
class MapCameraControls extends StatelessWidget {
  final MapController controller;
  final bool shiftDown;

  const MapCameraControls({super.key, required this.controller, this.shiftDown = false});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 10,
      top: shiftDown ? 60 : 10,
      child: Column(
        children: [
          _mapControlButton(icon: Icons.rotate_left, onPressed: () => controller.rotate(controller.camera.rotation - 15)),
          const SizedBox(height: 1),
          _mapControlButton(icon: Icons.rotate_right, onPressed: () => controller.rotate(controller.camera.rotation + 15)),
          const SizedBox(height: 1),
          _mapControlButton(icon: Icons.north, onPressed: () => controller.rotate(0)),
        ],
      ),
    );
  }
}

class MapFullScreenControl extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isFullScreen;

  const MapFullScreenControl({super.key, this.onPressed, this.isFullScreen = false});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 10,
      top: 10,
      child: _mapControlButton(
        icon: isFullScreen ? Icons.fullscreen_exit : Icons.fullscreen,
        onPressed: onPressed ?? () {},
      ),
    );
  }
}

Widget _mapControlButton({required IconData icon, required VoidCallback onPressed}) {
  return Material(
    color: Colors.white,
    elevation: 2,
    child: InkWell(
      onTap: onPressed, 
      child: SizedBox(width: 36, height: 36, child: Icon(icon, size: 20, color: Colors.grey[700])),
    ),
  );
}
