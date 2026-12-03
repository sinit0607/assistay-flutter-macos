import 'package:flutter/material.dart';

class ChartTheme {
  final Color backgroundColor;
  final Color gridLineColor;
  final Color axisLineColor;
  final TextStyle labelStyle;
  final TextStyle titleStyle;
  final EdgeInsets padding;
  final Color tooltipColor;
  final TextStyle tooltipTextStyle;

  const ChartTheme({
    this.backgroundColor = const Color.fromARGB(0, 250, 250, 249),
    this.gridLineColor = const Color(0xFFE0E0E0),
    this.axisLineColor = const Color(0xFF424242),
    this.labelStyle = const TextStyle(fontSize: 12, color: Colors.black87),
    this.titleStyle = const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    this.padding = const EdgeInsets.fromLTRB(40, 20, 20, 40),
    this.tooltipColor = const Color(0xFF424242),
    this.tooltipTextStyle = const TextStyle(color: Colors.white, fontSize: 12),
  });

  factory ChartTheme.dark() {
    return ChartTheme(
      backgroundColor: Colors.black,
      gridLineColor: Colors.grey[800]!,
      axisLineColor: Colors.grey[400]!,
      labelStyle: TextStyle(fontSize: 12, color: Colors.grey[300]),
      titleStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
      tooltipColor: Colors.grey[800]!,
      tooltipTextStyle: TextStyle(color: Colors.white, fontSize: 12),
    );
  }
}