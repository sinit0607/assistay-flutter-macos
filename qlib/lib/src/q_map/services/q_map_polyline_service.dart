import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:google_polyline_algorithm/google_polyline_algorithm.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'q_map_tile_url_builder.dart';
import '../models/polyline_response.dart';

/// Fetches route polylines from Google Directions API via proxy or directly.
class QMapPolylineService {
  QMapPolylineService._();

  static const _proxyUrl = 'https://dev.kuickapi.dinetestapi.com/api/send/direct';

  /// Fetches driving route between origin and destination.
  /// Returns list of [LatLng] pairs for each step, or empty list on error.
  static Future<List<List<LatLng>>> fetchRoute({
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    int? workspaceId,
    int? userId,
  }) async {
    final googleMapKey = QMapTileUrlBuilder.googleApiKey;
    if (googleMapKey.isEmpty) return [];

    final directionsUrl =
        'https://maps.googleapis.com/maps/api/directions/json'
        '?key=$googleMapKey'
        '&units=metric'
        '&origin=$originLat,$originLng'
        '&destination=$destLat,$destLng'
        '&mode=driving';

    try {
      final response = await http.post(
        headers: {
          'Content-Type': 'application/json',
          if (workspaceId != null) 'workspaceid': workspaceId.toString(),
          if (userId != null) 'userid': userId.toString(),
        },
        Uri.parse(_proxyUrl),
        body: jsonEncode(_buildProxyPayload(directionsUrl, workspaceId, userId)),
      );

      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final directionsBody = body['data']?['body'] ?? body;

      Map<String, dynamic> directionsJson;
      if (directionsBody is String) {
        directionsJson = jsonDecode(directionsBody) as Map<String, dynamic>;
      } else if (directionsBody is Map<String, dynamic>) {
        directionsJson = directionsBody;
      } else {
        return [];
      }

      if (directionsJson['status'] != 'OK') return [];

      final polylineResponse = PolylineResponse.fromJson(directionsJson);
      final result = _extractStepPolylines(polylineResponse);
      if (result.isEmpty) {
        return _fallbackToStartEndPoints(polylineResponse);
      }
      return result;
    } catch (e) {
      debugPrint('QMapPolylineService.fetchRoute error: $e');
      return [];
    }
  }

  static Map<String, dynamic> _buildProxyPayload(String url, int? workspaceId, int? userId) {
    return {
      'method': 'GET',
      'url': url,
      'headers': {
        'User-Agent': 'KuickPostmanRuntime/1.0',
        'Accept': '*/*',
        'Accept-Encoding': 'gzip, deflate, br',
        'Connection': 'keep-alive',
      },
      'body': {},
      'tabUuid': '691d7b85-65f6-4223-9119-70eb6ebc97e6',
      'request_id': 2490,
      'user_id': userId ?? 141,
      'workspace_id': workspaceId ?? 87,
      'auth': {
        'type': 'No Auth',
        'basicAuth': {'username': '', 'password': ''},
        'bearerToken': {'token': ''},
        'apiKey': {'key': '', 'value': '', 'addTo': 'Header'},
      },
      'skip_history': false,
    };
  }

  static List<List<LatLng>> _extractStepPolylines(PolylineResponse response) {
    final routes = response.routes;
    if (routes == null || routes.isEmpty) return [];

    final route = routes[0];

    // Prefer overview_polyline - decoded points follow the actual road path
    final encodedPoints = route.overviewPolyline?.points;
    if (encodedPoints != null && encodedPoints.isNotEmpty) {
      final decoded = _decodePolyline(encodedPoints);
      if (decoded.isNotEmpty) return [decoded];
    }

    // Fallback: decode each step's polyline for accurate per-segment path
    final legs = route.legs;
    if (legs == null || legs.isEmpty) return [];

    final steps = legs[0].steps;
    if (steps == null) return [];

    final polylines = <List<LatLng>>[];
    for (final step in steps) {
      final stepEncoded = step.polyline?.points;
      if (stepEncoded != null && stepEncoded.isNotEmpty) {
        final decoded = _decodePolyline(stepEncoded);
        if (decoded.isNotEmpty) polylines.add(decoded);
      }
    }
    return polylines;
  }

  static List<LatLng> _decodePolyline(String encoded) {
    try {
      final coords = decodePolyline(encoded);
      return coords
          .map((c) => LatLng(c[0].toDouble(), c[1].toDouble()))
          .toList();
    } catch (e) {
      debugPrint('QMapPolylineService._decodePolyline error: $e');
      return [];
    }
  }

  /// Fallback when polyline decoding fails: use start/end points per step.
  static List<List<LatLng>> _fallbackToStartEndPoints(PolylineResponse response) {
    final routes = response.routes;
    if (routes == null || routes.isEmpty) return [];

    final legs = routes[0].legs;
    if (legs == null || legs.isEmpty) return [];

    final steps = legs[0].steps;
    if (steps == null) return [];

    return steps.map((step) {
      final start = step.startLocation;
      final end = step.endLocation;
      if (start == null || end == null) return <LatLng>[];
      return [
        LatLng(start.lat!, start.lng!),
        LatLng(end.lat!, end.lng!),
      ];
    }).where((p) => p.length >= 2).toList();
  }
}
