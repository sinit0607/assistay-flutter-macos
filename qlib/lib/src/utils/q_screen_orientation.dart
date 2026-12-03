import 'package:flutter/services.dart';

class QScreenOrientation {
  static Future<void> lockScreenOrientation(String orientation) async {
    List<DeviceOrientation> orientations = [];
    switch (orientation) {
      case 'portrait_up':
        orientations = [DeviceOrientation.portraitUp];
        break;
      case 'portrait_down':
        orientations = [DeviceOrientation.portraitDown];
        break;
      case 'portrait_both':
        orientations = [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown];
        break;
      case 'landscape_left':
        orientations = [DeviceOrientation.landscapeLeft];
        break;
      case 'landscape_right':
        orientations = [DeviceOrientation.landscapeRight];
        break;
      case 'landscape_both':
        orientations = [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight];
        break;
      case 'both':
      default:
        orientations = [
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ];
        break;
    }
    await SystemChrome.setPreferredOrientations(orientations);
  }
}
