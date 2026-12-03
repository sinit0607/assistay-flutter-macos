import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'q_color_eyedropper_stub.dart'
    if (dart.library.js_interop) 'q_color_eyedropper_web.dart';

/// Configuration options for [QColorPicker], matching React's `ColorPicker.js`.
class QColorPickerConfig {
  final String pickerType; // "wheel" | "sliders" | "palette"
  final String initialColor;
  final bool showAlphaSlider;
  final bool showHexInput;
  final bool showRgbSliders;
  final bool showPresetColors;
  final List<String> presetColors;
  final bool showRecentColors;
  final int maxRecent;
  final bool showEyedropper;
  final String outputFormat; // "hex" | "rgb" | "rgba" | "hsl" | "hsla" | "hsv" | "hsva"

  const QColorPickerConfig({
    this.pickerType = 'wheel',
    this.initialColor = '#4a9eff',
    this.showAlphaSlider = false,
    this.showHexInput = true,
    this.showRgbSliders = false,
    this.showPresetColors = true,
    this.presetColors = const [
      '#f85149',
      '#58a6ff',
      '#3fb950',
      '#a371f7',
      '#d29922',
      '#ec6547',
    ],
    this.showRecentColors = true,
    this.maxRecent = 8,
    this.showEyedropper = true,
    this.outputFormat = 'hex',
  });
}

class QColorPickerMath {
  static const Map<String, String> namedColors = {
    'black': '#000000',
    'white': '#ffffff',
    'red': '#ff0000',
    'green': '#008000',
    'blue': '#0000ff',
    'yellow': '#ffff00',
    'cyan': '#00ffff',
    'magenta': '#ff00ff',
    'gray': '#808080',
    'grey': '#808080',
    'silver': '#c0c0c0',
    'maroon': '#800000',
    'navy': '#000080',
    'olive': '#800000',
    'purple': '#800080',
    'teal': '#008080',
    'orange': '#ffa500',
    'pink': '#ffc0cb',
    'brown': '#a52a2a',
    'gold': '#ffd700',
    'lime': '#00ff00',
    'violet': '#ee82ee',
    'indigo': '#4b0082',
  };

  static const List<String> paletteColors = [
    '#000000', '#434343', '#666666', '#999999', '#b7b7b7', '#cccccc', '#d9d9d9', '#ffffff',
    '#980000', '#ff0000', '#ff9900', '#ffff00', '#00ff00', '#00ffff', '#4a86e8', '#0000ff',
    '#9900ff', '#ff00ff', '#e6b8af', '#f4ccd0', '#fce5cd', '#fff2cc', '#d9ead3', '#d0e0e3',
    '#c9daf8', '#cfe2f3', '#d9d2e9', '#ead1dc', '#dd7e6b', '#ea9999', '#f9cb9c', '#ffe599',
    '#b6d7a8', '#a2c4c9', '#9fc5e8', '#a4c2f4', '#b4a7d6', '#d5a6bd', '#cc4125', '#e06666',
    '#f6b26b', '#ffd966', '#93c47d', '#76a5af', '#6fa8dc', '#6d9eeb', '#8e7cc3', '#c27ba0',
  ];

  static (int r, int g, int b, double a) parseColor(String? str) {
    if (str == null || str.trim().isEmpty) {
      return (74, 158, 255, 1.0);
    }
    String s = str.trim().toLowerCase();

    if (namedColors.containsKey(s)) {
      s = namedColors[s]!;
    }

    if (s.startsWith('#')) {
      final hex = s.substring(1);
      if (hex.length == 3) {
        final r = int.tryParse('${hex[0]}${hex[0]}', radix: 16) ?? 74;
        final g = int.tryParse('${hex[1]}${hex[1]}', radix: 16) ?? 158;
        final b = int.tryParse('${hex[2]}${hex[2]}', radix: 16) ?? 255;
        return (r, g, b, 1.0);
      }
      if (hex.length == 6) {
        final r = int.tryParse(hex.substring(0, 2), radix: 16) ?? 74;
        final g = int.tryParse(hex.substring(2, 4), radix: 16) ?? 158;
        final b = int.tryParse(hex.substring(4, 6), radix: 16) ?? 255;
        return (r, g, b, 1.0);
      }
      if (hex.length == 8) {
        final r = int.tryParse(hex.substring(0, 2), radix: 16) ?? 74;
        final g = int.tryParse(hex.substring(2, 4), radix: 16) ?? 158;
        final b = int.tryParse(hex.substring(4, 6), radix: 16) ?? 255;
        final aInt = int.tryParse(hex.substring(6, 8), radix: 16) ?? 255;
        return (r, g, b, aInt / 255.0);
      }
    }

    final rgbaReg = RegExp(
      r'^rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)(?:\s*,\s*([\d.]+))?\s*\)$',
      caseSensitive: false,
    );
    final match = rgbaReg.firstMatch(s);
    if (match != null) {
      final r = int.tryParse(match.group(1)!)?.clamp(0, 255) ?? 74;
      final g = int.tryParse(match.group(2)!)?.clamp(0, 255) ?? 158;
      final b = int.tryParse(match.group(3)!)?.clamp(0, 255) ?? 255;
      double a = 1.0;
      if (match.group(4) != null) {
        a = double.tryParse(match.group(4)!)?.clamp(0.0, 1.0) ?? 1.0;
      }
      return (r, g, b, a);
    }

    return (74, 158, 255, 1.0);
  }

  static (int r, int g, int b) hsvToRgb(double h, double s, double v) {
    h = ((h % 360) + 360) % 360 / 360;
    final i = (h * 6).floor();
    final f = h * 6 - i;
    final p = v * (1 - s);
    final q = v * (1 - f * s);
    final t = v * (1 - (1 - f) * s);
    double r, g, b;
    switch (i % 6) {
      case 0: r = v; g = t; b = p; break;
      case 1: r = q; g = v; b = p; break;
      case 2: r = p; g = v; b = t; break;
      case 3: r = p; g = q; b = v; break;
      case 4: r = t; g = p; b = v; break;
      default: r = v; g = p; b = q; break;
    }
    return ((r * 255).round(), (g * 255).round(), (b * 255).round());
  }

  static (double h, double s, double v) rgbToHsv(int r, int g, int b) {
    final rf = r / 255.0;
    final gf = g / 255.0;
    final bf = b / 255.0;
    final maxVal = math.max(rf, math.max(gf, bf));
    final minVal = math.min(rf, math.min(gf, bf));
    final d = maxVal - minVal;
    double h = 0;
    if (d != 0) {
      if (maxVal == rf) {
        h = ((gf - bf) / d) % 6;
      } else if (maxVal == gf) {
        h = (bf - rf) / d + 2;
      } else {
        h = (rf - gf) / d + 4;
      }
      h *= 60;
      if (h < 0) h += 360;
    }
    final s = maxVal == 0 ? 0.0 : d / maxVal;
    final v = maxVal;
    return (h, s, v);
  }

  static (int h, int s, int l) hsvToHsl(double h, double s, double v) {
    final l = v * (1 - s / 2);
    final sl = (l == 0 || l == 1) ? 0.0 : (v - l) / math.min(l, 1 - l);
    return (h.round(), (sl * 100).round(), (l * 100).round());
  }

  static String toHex(int r, int g, int b) {
    return '#${r.toRadixString(16).padLeft(2, '0')}${g.toRadixString(16).padLeft(2, '0')}${b.toRadixString(16).padLeft(2, '0')}';
  }

  static String formatColor({
    required int r,
    required int g,
    required int b,
    required double a,
    required double h,
    required double s,
    required double v,
    required String format,
  }) {
    final fmt = format.trim().toLowerCase();
    final alphaStr = a.toStringAsFixed(2);
    switch (fmt) {
      case 'rgb':
        return 'rgb($r, $g, $b)';
      case 'rgba':
        return 'rgba($r, $g, $b, $alphaStr)';
      case 'hsl':
        final hsl = hsvToHsl(h, s, v);
        return 'hsl(${hsl.$1}, ${hsl.$2}%, ${hsl.$3}%)';
      case 'hsla':
        final hsl = hsvToHsl(h, s, v);
        return 'hsla(${hsl.$1}, ${hsl.$2}%, ${hsl.$3}%, $alphaStr)';
      case 'hsv':
        return 'hsv(${h.round()}, ${(s * 100).round()}%, ${(v * 100).round()}%)';
      case 'hsva':
        return 'hsva(${h.round()}, ${(s * 100).round()}%, ${(v * 100).round()}%, $alphaStr)';
      case 'hex':
      default:
        return toHex(r, g, b);
    }
  }
}

/// Session-level persistent recent colors, matching React's `recentColors` array.
final List<String> _sessionRecentColors = [];

/// Color Picker modal utility for Flutter applications.
class QColorPicker {
  static Future<String?> show({
    required BuildContext context,
    QColorPickerConfig config = const QColorPickerConfig(),
  }) async {
    return showDialog<String?>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext ctx) => _QColorPickerDialog(config: config),
    );
  }
}

class _QColorPickerDialog extends StatefulWidget {
  final QColorPickerConfig config;

  const _QColorPickerDialog({required this.config});

  @override
  State<_QColorPickerDialog> createState() => _QColorPickerDialogState();
}

class _QColorPickerDialogState extends State<_QColorPickerDialog> {
  late double _h;
  late double _s;
  late double _v;
  late double _a;

  late TextEditingController _hexController;

  @override
  void initState() {
    super.initState();
    final parsed = QColorPickerMath.parseColor(widget.config.initialColor);
    final hsv = QColorPickerMath.rgbToHsv(parsed.$1, parsed.$2, parsed.$3);
    _h = hsv.$1;
    _s = hsv.$2;
    _v = hsv.$3;
    _a = parsed.$4;

    _hexController = TextEditingController(text: _currentFormattedValue());
  }

  @override
  void dispose() {
    _hexController.dispose();
    super.dispose();
  }

  (int r, int g, int b) _currentRgb() {
    return QColorPickerMath.hsvToRgb(_h, _s, _v);
  }

  Color _currentColor() {
    final (r, g, b) = _currentRgb();
    return Color.fromRGBO(r, g, b, _a);
  }

  String _currentFormattedValue() {
    final (r, g, b) = _currentRgb();
    return QColorPickerMath.formatColor(
      r: r,
      g: g,
      b: b,
      a: _a,
      h: _h,
      s: _s,
      v: _v,
      format: widget.config.outputFormat,
    );
  }

  void _applyColor(int r, int g, int b, [double? a]) {
    final hsv = QColorPickerMath.rgbToHsv(r, g, b);
    setState(() {
      _h = hsv.$1;
      _s = hsv.$2;
      _v = hsv.$3;
      if (a != null) _a = a;
      _hexController.text = _currentFormattedValue();
    });
  }

  void _applyColorString(String str) {
    final parsed = QColorPickerMath.parseColor(str);
    _applyColor(parsed.$1, parsed.$2, parsed.$3, parsed.$4);
  }

  void _onOk() {
    final (r, g, b) = _currentRgb();
    final hex = QColorPickerMath.toHex(r, g, b);
    _sessionRecentColors.removeWhere((c) => c.toLowerCase() == hex.toLowerCase());
    _sessionRecentColors.insert(0, hex);
    while (_sessionRecentColors.length > widget.config.maxRecent) {
      _sessionRecentColors.removeLast();
    }
    Navigator.of(context).pop(_currentFormattedValue());
  }

  void _onCancel() {
    Navigator.of(context).pop(null);
  }

  @override
  Widget build(BuildContext context) {
    final validTypes = ['wheel', 'sliders', 'palette'];
    final type = validTypes.contains(widget.config.pickerType.toLowerCase())
        ? widget.config.pickerType.toLowerCase()
        : 'wheel';

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): _onCancel,
      },
      child: Focus(
        autofocus: true,
        child: Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          backgroundColor: Colors.white,
          insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Main View (wheel / sliders / palette)
                  if (type == 'wheel') _buildWheelView(),
                  if (type == 'sliders') _buildSlidersView(),
                  if (type == 'palette') _buildPaletteView(),

                  const SizedBox(height: 8),

                  // 2. Alpha slider (optional)
                  if (widget.config.showAlphaSlider) _buildAlphaSlider(),

                  // 3. Extra RGB sliders (optional, outside sliders mode)
                  if (widget.config.showRgbSliders && type != 'sliders')
                    _buildExtraRgbSliders(),

                  // 4. Preview box + Hex input + Eyedropper row
                  _buildInputRow(),

                  // 5. Presets Swatches
                  if (widget.config.showPresetColors &&
                      widget.config.presetColors.isNotEmpty)
                    _buildPresetsRow(),

                  // 6. Recent Colors Swatches
                  if (widget.config.showRecentColors &&
                      _sessionRecentColors.isNotEmpty)
                    _buildRecentRow(),

                  const SizedBox(height: 12),

                  // 7. Footer buttons (Cancel / OK)
                  _buildFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWheelView() {
    final satRgb = QColorPickerMath.hsvToRgb(_h, _s, 1.0);
    final satColor = Color.fromRGBO(satRgb.$1, satRgb.$2, satRgb.$3, 1.0);

    return Column(
      children: [
        SizedBox(
          width: 180,
          height: 180,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final size = constraints.biggest;
              final radius = math.min(size.width, size.height) / 2 - 4;
              final center = Offset(size.width / 2, size.height / 2);

              final angleRad = _h * math.pi / 180.0;
              final dist = _s * radius;
              final thumbX = center.dx + dist * math.cos(angleRad);
              final thumbY = center.dy + dist * math.sin(angleRad);

              void handleTouch(Offset localPos) {
                final dx = localPos.dx - center.dx;
                final dy = localPos.dy - center.dy;
                var angle = math.atan2(dy, dx) * 180.0 / math.pi;
                if (angle < 0) angle += 360;
                final currentDist = math.sqrt(dx * dx + dy * dy);
                final sat = (currentDist / radius).clamp(0.0, 1.0);

                setState(() {
                  _h = angle;
                  _s = sat;
                  _hexController.text = _currentFormattedValue();
                });
              }

              return MouseRegion(
                cursor: SystemMouseCursors.precise,
                child: GestureDetector(
                  onPanDown: (d) => handleTouch(d.localPosition),
                  onPanUpdate: (d) => handleTouch(d.localPosition),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CustomPaint(
                        size: size,
                        painter: _QWheelPainter(radius: radius),
                      ),
                      Positioned(
                        left: thumbX - 8,
                        top: thumbY - 8,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _currentColor(),
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black38,
                                blurRadius: 3,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const SizedBox(
              width: 38,
              child: Text(
                'Bright',
                style: TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
              ),
            ),
            Expanded(
              child: Container(
                height: 14,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  gradient: LinearGradient(
                    colors: [Colors.black, satColor],
                  ),
                ),
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 14,
                    activeTrackColor: Colors.transparent,
                    inactiveTrackColor: Colors.transparent,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                    thumbColor: Colors.white,
                    overlayShape: SliderComponentShape.noOverlay,
                  ),
                  child: Slider(
                    value: (_v * 100).clamp(0.0, 100.0),
                    min: 0,
                    max: 100,
                    onChanged: (val) {
                      setState(() {
                        _v = val / 100.0;
                        _hexController.text = _currentFormattedValue();
                      });
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSlidersView() {
    final (r, g, b) = _currentRgb();
    final pureHue = QColorPickerMath.hsvToRgb(_h, 1.0, 1.0);
    final pureHueColor = Color.fromRGBO(pureHue.$1, pureHue.$2, pureHue.$3, 1.0);
    final grayVal = (_v * 255).round();
    final grayColor = Color.fromRGBO(grayVal, grayVal, grayVal, 1.0);
    final satRgb = QColorPickerMath.hsvToRgb(_h, _s, 1.0);
    final satColor = Color.fromRGBO(satRgb.$1, satRgb.$2, satRgb.$3, 1.0);

    Widget sliderRow({
      required String label,
      required double value,
      required double min,
      required double max,
      required Gradient gradient,
      required ValueChanged<double> onChanged,
      required String displayValue,
    }) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          children: [
            SizedBox(
              width: 14,
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4B5563),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Container(
                height: 14,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  gradient: gradient,
                ),
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 14,
                    activeTrackColor: Colors.transparent,
                    inactiveTrackColor: Colors.transparent,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                    thumbColor: Colors.white,
                    overlayShape: SliderComponentShape.noOverlay,
                  ),
                  child: Slider(
                    value: value.clamp(min, max),
                    min: min,
                    max: max,
                    onChanged: onChanged,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 6),
            SizedBox(
              width: 28,
              child: Text(
                displayValue,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 11,
                  fontFamily: 'monospace',
                  color: Color(0xFF6B7280),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        sliderRow(
          label: 'H',
          value: _h,
          min: 0,
          max: 360,
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFF0000),
              Color(0xFFFFFF00),
              Color(0xFF00FF00),
              Color(0xFF00FFFF),
              Color(0xFF0000FF),
              Color(0xFFFF00FF),
              Color(0xFFFF0000),
            ],
          ),
          onChanged: (val) {
            setState(() {
              _h = val;
              _hexController.text = _currentFormattedValue();
            });
          },
          displayValue: _h.round().toString(),
        ),
        sliderRow(
          label: 'S',
          value: _s * 100,
          min: 0,
          max: 100,
          gradient: LinearGradient(colors: [grayColor, pureHueColor]),
          onChanged: (val) {
            setState(() {
              _s = val / 100.0;
              _hexController.text = _currentFormattedValue();
            });
          },
          displayValue: (_s * 100).round().toString(),
        ),
        sliderRow(
          label: 'V',
          value: _v * 100,
          min: 0,
          max: 100,
          gradient: LinearGradient(colors: [Colors.black, satColor]),
          onChanged: (val) {
            setState(() {
              _v = val / 100.0;
              _hexController.text = _currentFormattedValue();
            });
          },
          displayValue: (_v * 100).round().toString(),
        ),
        const Divider(height: 12, thickness: 1, color: Color(0xFFE5E7EB)),
        sliderRow(
          label: 'R',
          value: r.toDouble(),
          min: 0,
          max: 255,
          gradient: LinearGradient(
            colors: [Color.fromRGBO(0, g, b, 1.0), Color.fromRGBO(255, g, b, 1.0)],
          ),
          onChanged: (val) => _applyColor(val.round(), g, b),
          displayValue: r.toString(),
        ),
        sliderRow(
          label: 'G',
          value: g.toDouble(),
          min: 0,
          max: 255,
          gradient: LinearGradient(
            colors: [Color.fromRGBO(r, 0, b, 1.0), Color.fromRGBO(r, 255, b, 1.0)],
          ),
          onChanged: (val) => _applyColor(r, val.round(), b),
          displayValue: g.toString(),
        ),
        sliderRow(
          label: 'B',
          value: b.toDouble(),
          min: 0,
          max: 255,
          gradient: LinearGradient(
            colors: [Color.fromRGBO(r, g, 0, 1.0), Color.fromRGBO(r, g, 255, 1.0)],
          ),
          onChanged: (val) => _applyColor(r, g, val.round()),
          displayValue: b.toString(),
        ),
      ],
    );
  }

  Widget _buildPaletteView() {
    final currentHex = QColorPickerMath.toHex(_currentRgb().$1, _currentRgb().$2, _currentRgb().$3).toLowerCase();

    return Container(
      height: 180,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        border: Border.all(color: const Color(0xFFF3F4F6)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 8,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
        ),
        itemCount: QColorPickerMath.paletteColors.length,
        itemBuilder: (context, index) {
          final cHex = QColorPickerMath.paletteColors[index];
          final parsed = QColorPickerMath.parseColor(cHex);
          final isSelected = cHex.toLowerCase() == currentHex;

          return MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => _applyColorString(cHex),
              child: Container(
                decoration: BoxDecoration(
                  color: Color.fromRGBO(parsed.$1, parsed.$2, parsed.$3, 1.0),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: isSelected ? const Color(0xFF3B82F6) : Colors.black12,
                    width: isSelected ? 2.5 : 1,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAlphaSlider() {
    final (r, g, b) = _currentRgb();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const SizedBox(
            width: 38,
            child: Text(
              'Alpha',
              style: TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
            ),
          ),
          Expanded(
            child: Container(
              height: 14,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(7),
                gradient: LinearGradient(
                  colors: [
                    Color.fromRGBO(r, g, b, 0.0),
                    Color.fromRGBO(r, g, b, 1.0),
                  ],
                ),
              ),
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 14,
                  activeTrackColor: Colors.transparent,
                  inactiveTrackColor: Colors.transparent,
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                  thumbColor: Colors.white,
                  overlayShape: SliderComponentShape.noOverlay,
                ),
                child: Slider(
                  value: _a.clamp(0.0, 1.0),
                  min: 0,
                  max: 1.0,
                  onChanged: (val) {
                    setState(() {
                      _a = val;
                      _hexController.text = _currentFormattedValue();
                    });
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          SizedBox(
            width: 32,
            child: Text(
              '${(_a * 100).round()}%',
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 11,
                fontFamily: 'monospace',
                color: Color(0xFF6B7280),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExtraRgbSliders() {
    final (r, g, b) = _currentRgb();

    Widget rgbRow(String label, int val, ValueChanged<double> onChanged) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            SizedBox(
              width: 14,
              child: Text(
                label,
                style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 4,
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                  overlayShape: SliderComponentShape.noOverlay,
                ),
                child: Slider(
                  value: val.toDouble().clamp(0, 255),
                  min: 0,
                  max: 255,
                  onChanged: onChanged,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        rgbRow('R', r, (val) => _applyColor(val.round(), g, b)),
        rgbRow('G', g, (val) => _applyColor(r, val.round(), b)),
        rgbRow('B', b, (val) => _applyColor(r, g, val.round())),
      ],
    );
  }

  Widget _buildInputRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _currentColor(),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE5E7EB)),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (widget.config.showHexInput)
            Expanded(
              child: SizedBox(
                height: 36,
                child: TextField(
                  controller: _hexController,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13,
                    color: Color(0xFF111827),
                  ),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFF2563EB)),
                    ),
                  ),
                  onSubmitted: (val) {
                    _applyColorString(val);
                  },
                ),
              ),
            ),
          if (widget.config.showEyedropper && isEyeDropperSupported) ...[
            const SizedBox(width: 8),
            InkWell(
              onTap: () async {
                final pickedHex = await pickColorWithEyeDropper();
                if (pickedHex != null && mounted) {
                  _applyColorString(pickedHex);
                }
              },
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFD1D5DB)),
                ),
                alignment: Alignment.center,
                child: const Text(
                  '🎯',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPresetsRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Presets',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Color(0xFF9CA3AF),
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: widget.config.presetColors.map((hex) {
            final parsed = QColorPickerMath.parseColor(hex);
            return MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => _applyColorString(hex),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(parsed.$1, parsed.$2, parsed.$3, 1.0),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.black12),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 6),
      ],
    );
  }

  Widget _buildRecentRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Color(0xFF9CA3AF),
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: _sessionRecentColors.map((hex) {
            final parsed = QColorPickerMath.parseColor(hex);
            return MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => _applyColorString(hex),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(parsed.$1, parsed.$2, parsed.$3, 1.0),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.black12),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 6),
      ],
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: _onCancel,
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF6B7280),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          ),
          child: const Text(
            'Cancel',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: _onOk,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2563EB),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 0,
          ),
          child: const Text(
            'OK',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _QWheelPainter extends CustomPainter {
  final double radius;

  _QWheelPainter({required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // 1. Sweep gradient for 360 Hue
    const sweepGradient = SweepGradient(
      colors: [
        Color(0xFFFF0000),
        Color(0xFFFFFF00),
        Color(0xFF00FF00),
        Color(0xFF00FFFF),
        Color(0xFF0000FF),
        Color(0xFFFF00FF),
        Color(0xFFFF0000),
      ],
    );

    final sweepPaint = Paint()
      ..shader = sweepGradient.createShader(
        Rect.fromCircle(center: center, radius: radius),
      )
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, sweepPaint);

    // 2. Radial gradient for Saturation (center white -> edge transparent)
    final radialGradient = RadialGradient(
      colors: [
        Colors.white,
        const Color(0x00FFFFFF),
      ],
      stops: const [0.0, 1.0],
    );

    final radialPaint = Paint()
      ..shader = radialGradient.createShader(
        Rect.fromCircle(center: center, radius: radius),
      )
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, radialPaint);
  }

  @override
  bool shouldRepaint(covariant _QWheelPainter oldDelegate) =>
      oldDelegate.radius != radius;
}
