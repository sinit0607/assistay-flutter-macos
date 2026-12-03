
class MarkerPathModel {
  String? id;
  String? srcMarkerId;
  String? desMarkerId;
  String? srcLatitude;
  String? srcLongitude;
  String? desLatitude;
  String? desLongitude;
  String? srcName;
  String? desName;
  String? pathType;
  String? strokeColor;
  String? strokeWidth;
  String? strokeWidthUnit;

  MarkerPathModel({
     this.id,
     this.srcMarkerId,
     this.desMarkerId,
     this.srcLatitude,
     this.srcLongitude,
     this.desLatitude,
     this.desLongitude,
     this.srcName,
     this.desName,
     this.pathType,
     this.strokeColor,
     this.strokeWidth,
     this.strokeWidthUnit,
  });

  // Factory constructor to create MarkerPathModel from a JSON object
  factory MarkerPathModel.fromJson(Map<String, dynamic> json) {
    return MarkerPathModel(
      id: json['id']?? '',
      srcMarkerId: json['srcMarkerId'],
      desMarkerId: json['desMarkerId'],
      srcLatitude: json['srcLatitude']?? '',
      srcLongitude: json['srcLongitude']?? '',
      desLatitude: json['desLatitude']?? '',
      desLongitude: json['desLongitude']?? '',
      srcName: json['srcName']?? '',
      desName: json['desName']?? '',
      pathType: json['pathType'],
      strokeColor: json['strokeColor'],
      strokeWidth: json['strokeWidth'],
      strokeWidthUnit: json['strokeWidthUnit'],
    );
  }

  // Method to convert MarkerPathModel to a JSON object
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'srcMarkerId': srcMarkerId,
      'desMarkerId': desMarkerId,
      'srcLatitude': srcLatitude,
      'srcLongitude': srcLongitude,
      'desLatitude': desLatitude,
      'desLongitude': desLongitude,
      "srcName": srcName,
      "desName": desName,
      "pathType": pathType,
      "strokeColor": strokeColor,
      "strokeWidth": strokeWidth,
      "strokeWidthUnit": strokeWidthUnit,
    };
  }

  /// copyWith
  
  MarkerPathModel copyWith({
    String? id,
    String? srcMarkerId,
    String? desMarkerId,
    String? srcLatitude,
    String? srcLongitude,
    String? desLatitude,
    String? desLongitude,
    String? srcName,
    String? desName,
    String? pathType,
    String? strokeColor,
    String? strokeWidth,
    String? strokeWidthUnit,
  }) {
    return MarkerPathModel(
      id: id ?? this.id,
      srcMarkerId: srcMarkerId ?? this.srcMarkerId,
      desMarkerId: desMarkerId ?? this.desMarkerId,
      srcLatitude: srcLatitude ?? this.srcLatitude,
      srcLongitude: srcLongitude ?? this.srcLongitude,
      desLatitude: desLatitude ?? this.desLatitude,
      desLongitude: desLongitude ?? this.desLongitude,
      srcName: srcName ?? this.srcName,
      desName: desName ?? this.desName,
      pathType: pathType ?? this.pathType,
      strokeColor: strokeColor ?? this.strokeColor,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      strokeWidthUnit: strokeWidthUnit ?? this.strokeWidthUnit,
    );
  }

  /// copyWith other marker path
  
  MarkerPathModel copyWithMarkerPath(MarkerPathModel markerPathModel){
    return MarkerPathModel(
      id: markerPathModel.id??id,
      srcMarkerId: markerPathModel.srcMarkerId??srcMarkerId,
      desMarkerId: markerPathModel.desMarkerId??desMarkerId,
      srcLatitude: markerPathModel.srcLatitude??srcLatitude,
      srcLongitude: markerPathModel.srcLongitude??srcLongitude,
      desLatitude: markerPathModel.desLatitude??desLatitude,
      desLongitude: markerPathModel.desLongitude??desLongitude,
      srcName: markerPathModel.srcName??srcName,
      desName: markerPathModel.desName??desName,
      pathType: markerPathModel.pathType??pathType,
      strokeColor: markerPathModel.strokeColor??strokeColor,
      strokeWidth: markerPathModel.strokeWidth??strokeWidth,
      strokeWidthUnit: markerPathModel.strokeWidthUnit??strokeWidthUnit,
    );
  }


}

