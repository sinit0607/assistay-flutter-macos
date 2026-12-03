import 'package:flutter/material.dart';
export '../models/chart_config.dart' show LegendPosition;
import '../models/chart_config.dart';

const List<Color> defaultColorList = [
  Color(0xFFA7D1FB),
  Color(0xFF8AC4FF),
  Color(0xFFCADDF0),
  Color(0xFF82B1FF),
  Color(0xFFBBDEFB),
  Color(0xFF90CAF9),
  Color(0xFF64B5F6),
  Color(0xFF42A5F5),
];

Color getChartColorAtIndex(List<Color> colorList, int index) {
  if (colorList.isEmpty) return Colors.blue;
  if (index < 0) return colorList.first;
  if (index >= colorList.length) return colorList[index % colorList.length];
  return colorList[index];
}

enum ChartType { disc, ring }

String colorToHex(Color color) {
  return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
}

// Gradient presets
final Map<String, List<Gradient>> gradientPresets = {
  'blue': [
    LinearGradient(colors: [Colors.blue.shade700, Colors.blue.shade50]),
    LinearGradient(
        colors: [Colors.lightBlue.shade700, Colors.lightBlue.shade50]),
    LinearGradient(colors: [Colors.indigo.shade700, Colors.indigo.shade50]),
  ],
  'rainbow': [
    LinearGradient(colors: [Colors.red, Colors.orange]),
    LinearGradient(colors: [Colors.orange, Colors.yellow]),
    LinearGradient(colors: [Colors.yellow, Colors.green]),
    LinearGradient(colors: [Colors.green, Colors.blue]),
    LinearGradient(colors: [Colors.blue, Colors.purple]),
  ],
  'sunset': [
    LinearGradient(colors: [Colors.orange.shade700, Colors.orange.shade300]),
    LinearGradient(colors: [Colors.red.shade700, Colors.pink.shade300]),
    LinearGradient(colors: [Colors.purple.shade700, Colors.purple.shade300]),
  ],
};

final categories = [
  'Sales',
  'Marketing',
  'Support',
  'HR',
  'Finance',
  'IT',
  'Operations',
  'Research',
  'Development',
  'Quality',
  'Legal',
  'Admin',
  'Training',
  'Analytics',
  'Strategy',
  'Consulting',
  'Design',
  'Testing',
  'Security',
  'Compliance',
  'Innovation',
  'Planning',
  'Coordination',
  'Monitoring',
];

final List<Color> defaultColors = [
  const Color(0xFFE74C3C),
  const Color(0xFFF39C12),
  const Color(0xFF27AE60),
  const Color(0xFF3498DB),
  const Color(0xFF9B59B6),
  const Color(0xFF1ABC9C),
  const Color(0xFFE67E22),
  const Color(0xFF34495E),
  const Color(0xFFF1C40F),
  const Color(0xFF95A5A6),
  const Color(0xFF2ECC71),
  const Color(0xFFFF6B6B),
  const Color(0xFF4ECDC4),
  const Color(0xFF45B7D1),
  const Color(0xFF96CEB4),
  const Color(0xFFFFC85C),
  const Color(0xFFFF6B9D),
  const Color(0xFF6C5CE7),
  const Color(0xFFA8E6CF),
  const Color(0xFFFFD93D),
];
