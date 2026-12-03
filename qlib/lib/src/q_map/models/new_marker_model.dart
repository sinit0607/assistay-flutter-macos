import 'package:flutter/material.dart';
import '../../utils/q_widget_utils.dart';

class MarkerModel  {
  final  String? id;
  final  String? latitude;
  final  String? longitude;
  final  String? title;
  final  String? snippet;
  final  String? icon;
  final  String? name;
  final  String? tooltip;
  final  String? markerIconSize;
  final  String? radiusColor;
  final  String? markerIconType;
  final  String? markerRadiusType;
  final  String? defaultMarkerIcon;
  final  String? markerRadiusValue;
  final  String? markerAccordianValue;
  final String ? color;


  const MarkerModel({
     this.id,
     this.latitude,
     this.longitude,
     this.title,
     this.snippet,
     this.icon,
     this.name,
     this.tooltip,
     this.markerIconSize,
     this.radiusColor,
     this.markerIconType,
     this.markerRadiusType,
     this.markerRadiusValue,
     this.defaultMarkerIcon,
     this.markerAccordianValue,
     this.color
  });

  // Method to convert MarkerModel to Google Maps Marker
 /* Future<Marker> toMarker() async {
    return Marker(
      markerId: MarkerId(id),
      position: LatLng(latitude, longitude),
      infoWindow: InfoWindow(
        title: title,
        snippet: snippet,
      ),
      //icon: networkIcon
    );
  }*/

 






  // Factory constructor to create MarkerModel from a JSON object
  factory MarkerModel.fromJson(Map<String, dynamic> json) {
    return MarkerModel(
      id: json['id']?? '',
      latitude: json['latitude']?? '',
      longitude: json['longitude']?? '',
      title: json['title']?? '',
      snippet: json['snippet']?? '',
      icon: json['icon']?? '',
      name: json['name']?? '',
      tooltip: json['tooltip']?? '',
      markerIconSize: json['markerIconSize']?? '',
      radiusColor: json['radiusColor']?? '',
      markerIconType: json['markerIconType']?? '',
      markerRadiusType: json['markerRadiusType']?? '',
      markerRadiusValue: json['markerRadiusValue']?? '',
      defaultMarkerIcon: json['defaultMarkerIcon']?? '',
      markerAccordianValue: json['markerAccordianValue']?? '',
      color: json['color'],
    );
  }


  /// Get
  /// color
  Color? getColorData(BuildContext context) => getColor(color, context);


  // Method to convert MarkerModel to a JSON object
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'latitude': latitude,
      'longitude': longitude,
      'title': title,
      'snippet': snippet,
      "icon": icon,
      "name": name,
      "tooltip": tooltip,
      "markerIconSize": markerIconSize,
      "radiusColor": radiusColor,
      "markerIconType": markerIconType,
      "markerRadiusType": markerRadiusType,
      "markerRadiusValue": markerRadiusValue,
      "defaultMarkerIcon": defaultMarkerIcon,
      "markerAccordianValue": markerAccordianValue,
      "color": color
    };
  }

  /// copyWith
  MarkerModel copyWith({
    String? id,
    String? latitude,
    String? longitude,
    String? title,
    String? snippet,
    String? icon,
    String? name,
    String? tooltip,
    String? markerIconSize,
    String? radiusColor,
    String? markerIconType,
    String? markerRadiusType,
    String? markerRadiusValue,
    String? defaultMarkerIcon,
    String? markerAccordianValue,
    String ?color,
    
  }) {
    return MarkerModel(
      id: id ?? this.id,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      title: title ?? this.title,
      snippet: snippet ?? this.snippet,
      icon: icon ?? this.icon,
      name: name ?? this.name,
      tooltip: tooltip ?? this.tooltip,
      markerIconSize: markerIconSize ?? this.markerIconSize,
      radiusColor: radiusColor ?? this.radiusColor,
      markerIconType: markerIconType ?? this.markerIconType,
      markerRadiusType: markerRadiusType ?? this.markerRadiusType,
      markerRadiusValue: markerRadiusValue ?? this.markerRadiusValue,
      defaultMarkerIcon: defaultMarkerIcon ?? this.defaultMarkerIcon,
      markerAccordianValue: markerAccordianValue ?? this.markerAccordianValue,
      color: (markerIconType == "default" || markerIconType == null) ? (color ?? this.color) : null
    );
  }


  /// copyWith another marker
  
  MarkerModel copyWithMarker(MarkerModel marker){
    return MarkerModel(
      id: marker.id??id,
      latitude: marker.latitude??latitude,
      longitude: marker.longitude??longitude,
      title: marker.title??title,
      snippet: marker.snippet??snippet,
      icon: marker.icon??icon,
      name: marker.name??name,
      tooltip: marker.tooltip??tooltip,
      markerIconSize: marker.markerIconSize??markerIconSize,
      radiusColor: marker.radiusColor??radiusColor,
      markerIconType: marker.markerIconType??markerIconType,
      markerRadiusType: marker.markerRadiusType??markerRadiusType,
      markerRadiusValue: marker.markerRadiusValue??markerRadiusValue,
      defaultMarkerIcon: marker.defaultMarkerIcon??defaultMarkerIcon,
      markerAccordianValue: marker.markerAccordianValue??markerAccordianValue,
      color: (markerIconType == "default" || markerIconType == null) ? marker.color : null
      
    );
  }


}
