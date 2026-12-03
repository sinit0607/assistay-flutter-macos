import 'package:latlong2/latlong.dart';

class HeatmapData {
  final double latitude;
  final double longitude;
  final double weight;

  HeatmapData({
    required this.latitude,
    required this.longitude,
    required this.weight,
  });

  factory HeatmapData.fromJson(Map<String, dynamic> json) {
    return HeatmapData(
      latitude: json['latitude'],
      longitude: json['longitude'],
      weight: json['weight'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'weight': weight,
    };
  }
}

class GradientModel {
  final String? color;
  final String? offset;

  GradientModel({this.color, this.offset});

  factory GradientModel.fromJson(Map<String, dynamic> json) {
    return GradientModel(
      color: json['color'],
      offset: json['offset'],
    );
  }
}

class WeightedLatLng {
  final LatLng point;
  final double intensity;

  WeightedLatLng(this.point, this.intensity);
}