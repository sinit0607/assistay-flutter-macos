import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

/// Modal crop popup matching Kuick Studio CMS `uploadImageAllowCrop: true`.
///
/// Features:
/// - Interactive pan and pinch-to-zoom over the crop frame
/// - Semi-transparent scrim cutout with 3x3 rule-of-thirds grid & corner brackets
/// - 90-degree clockwise rotation
/// - Locked or switchable aspect ratios (Free, 1:1, 4:3, 16:9)
/// - Pure Flutter: works on Web, Android, iOS, Windows, macOS, Linux
class QCropDialog extends StatefulWidget {
  final Uint8List imageBytes;
  final double? targetAspectRatio;
  final String title;

  const QCropDialog({
    super.key,
    required this.imageBytes,
    this.targetAspectRatio,
    this.title = 'Crop Image',
  });

  /// Presents the crop popup using the given [context] or active navigator.
  /// Returns the cropped [Uint8List] bytes on confirm, or `null` on cancel.
  static Future<Uint8List?> show({
    required BuildContext context,
    required Uint8List imageBytes,
    double? targetAspectRatio,
    String title = 'Crop Image',
  }) {
    return showDialog<Uint8List>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black87,
      builder: (ctx) => QCropDialog(
        imageBytes: imageBytes,
        targetAspectRatio: targetAspectRatio,
        title: title,
      ),
    );
  }

  @override
  State<QCropDialog> createState() => _QCropDialogState();
}

class _QCropDialogState extends State<QCropDialog> {
  img.Image? _decodedImage;
  bool _isLoading = true;
  bool _isCropping = false;

  double? _aspectRatio;
  int _rotationQuarters = 0; // 0, 1, 2, 3 (each is 90 deg clockwise)

  double _scale = 1.0;
  double _baseScale = 1.0;
  double _minScale = 1.0;
  Offset _position = Offset.zero; // image center relative to viewport center
  Offset _startFocalPoint = Offset.zero;
  Offset _startPosition = Offset.zero;

  @override
  void initState() {
    super.initState();
    _aspectRatio = widget.targetAspectRatio;
    _decodeInputImage();
  }

  Future<void> _decodeInputImage() async {
    try {
      final decoded = img.decodeImage(widget.imageBytes);
      if (mounted) {
        setState(() {
          _decodedImage = decoded;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  int get _effectiveWidth {
    if (_decodedImage == null) return 1;
    return _rotationQuarters % 2 == 0
        ? _decodedImage!.width
        : _decodedImage!.height;
  }

  int get _effectiveHeight {
    if (_decodedImage == null) return 1;
    return _rotationQuarters % 2 == 0
        ? _decodedImage!.height
        : _decodedImage!.width;
  }

  String get _aspectRatioLabel {
    if (_aspectRatio == null) return 'Free';
    if ((_aspectRatio! - 1.0).abs() < 0.05) return '1:1';
    if ((_aspectRatio! - (4.0 / 3.0)).abs() < 0.05) return '4:3';
    if ((_aspectRatio! - (16.0 / 9.0)).abs() < 0.05) return '16:9';
    return '${_aspectRatio!.toStringAsFixed(2)}:1';
  }

  Rect _calculateCropBoxRect(Size viewportSize) {
    final maxW = viewportSize.width * 0.90;
    final maxH = viewportSize.height * 0.72;

    double boxW = maxW;
    double boxH = maxH;

    final ratio = _aspectRatio ?? (_effectiveWidth / _effectiveHeight);
    if (maxW / maxH > ratio) {
      boxH = maxH;
      boxW = boxH * ratio;
    } else {
      boxW = maxW;
      boxH = boxW / ratio;
    }

    return Rect.fromCenter(
      center: Offset(viewportSize.width / 2, viewportSize.height / 2),
      width: boxW,
      height: boxH,
    );
  }

  void _clampPositionAndScale(Rect cropRect) {
    // Minimum scale so the image always covers the crop box
    final minScaleW = cropRect.width / _effectiveWidth;
    final minScaleH = cropRect.height / _effectiveHeight;
    _minScale = math.max(minScaleW, minScaleH);

    if (_scale < _minScale) {
      _scale = _minScale;
    }

    final halfW = (_effectiveWidth * _scale) / 2.0;
    final halfH = (_effectiveHeight * _scale) / 2.0;

    final minX = cropRect.right - halfW;
    final maxX = cropRect.left + halfW;
    final minY = cropRect.bottom - halfH;
    final maxY = cropRect.top + halfH;

    final clampedX = minX > maxX ? cropRect.center.dx : _position.dx.clamp(minX, maxX);
    final clampedY = minY > maxY ? cropRect.center.dy : _position.dy.clamp(minY, maxY);

    _position = Offset(clampedX, clampedY);
  }

  void _onRotate() {
    setState(() {
      _rotationQuarters = (_rotationQuarters + 1) % 4;
      _scale = 1.0; // reset scale on rotate
      _position = Offset.zero;
    });
  }

  void _onReset(Rect cropRect) {
    setState(() {
      _rotationQuarters = 0;
      _aspectRatio = widget.targetAspectRatio;
      final minScaleW = cropRect.width / _effectiveWidth;
      final minScaleH = cropRect.height / _effectiveHeight;
      _scale = math.max(minScaleW, minScaleH);
      _position = cropRect.center;
    });
  }

  Future<void> _onCrop(Rect cropRect) async {
    if (_decodedImage == null) {
      Navigator.of(context).pop(widget.imageBytes);
      return;
    }

    setState(() => _isCropping = true);

    try {
      img.Image working = _decodedImage!;
      if (_rotationQuarters > 0) {
        working = img.copyRotate(working, angle: _rotationQuarters * 90);
      }

      final effW = working.width;
      final effH = working.height;

      final imgLeft = _position.dx - (effW * _scale) / 2.0;
      final imgTop = _position.dy - (effH * _scale) / 2.0;

      final rawCropX = ((cropRect.left - imgLeft) / _scale).round();
      final rawCropY = ((cropRect.top - imgTop) / _scale).round();
      final rawCropW = (cropRect.width / _scale).round();
      final rawCropH = (cropRect.height / _scale).round();

      final cropX = rawCropX.clamp(0, effW - 1);
      final cropY = rawCropY.clamp(0, effH - 1);
      final cropW = rawCropW.clamp(1, effW - cropX);
      final cropH = rawCropH.clamp(1, effH - cropY);

      final cropped = img.copyCrop(
        working,
        x: cropX,
        y: cropY,
        width: cropW,
        height: cropH,
      );

      final outBytes = Uint8List.fromList(img.encodePng(cropped));
      if (mounted) {
        Navigator.of(context).pop(outBytes);
      }
    } catch (_) {
      if (mounted) {
        Navigator.of(context).pop(widget.imageBytes);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      backgroundColor: const Color(0xFF18181B),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: 600,
        height: 720,
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
            : Column(
                children: [
                  // ── Top Header ───────────────────────────────────────────
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Color(0xFF27272A), width: 1),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.white70),
                          tooltip: 'Cancel',
                          onPressed: () => Navigator.of(context).pop(null),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              widget.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                              decoration: BoxDecoration(
                                color: const Color(0xFF27272A),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                _aspectRatioLabel,
                                style: const TextStyle(
                                  color: Colors.white60,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2563EB),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: _isCropping
                              ? null
                              : () {
                                  final renderBox = context.findRenderObject() as RenderBox?;
                                  final size = renderBox?.size ?? const Size(600, 720);
                                  final cropRect = _calculateCropBoxRect(size);
                                  _onCrop(cropRect);
                                },
                          icon: _isCropping
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.check, size: 18),
                          label: Text(_isCropping ? 'Cropping...' : 'Crop'),
                        ),
                      ],
                    ),
                  ),

                  // ── Crop Viewport ────────────────────────────────────────
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final size = Size(constraints.maxWidth, constraints.maxHeight);
                        final cropRect = _calculateCropBoxRect(size);

                        // Initialize scale and position once viewport is known
                        if (_position == Offset.zero) {
                          final minScaleW = cropRect.width / _effectiveWidth;
                          final minScaleH = cropRect.height / _effectiveHeight;
                          _scale = math.max(minScaleW, minScaleH);
                          _position = cropRect.center;
                        }

                        _clampPositionAndScale(cropRect);

                        return GestureDetector(
                          onScaleStart: (details) {
                            _startFocalPoint = details.focalPoint;
                            _startPosition = _position;
                            _baseScale = _scale;
                          },
                          onScaleUpdate: (details) {
                            setState(() {
                              _scale = (_baseScale * details.scale)
                                  .clamp(_minScale, _minScale * 6.0);
                              _position = _startPosition +
                                  (details.focalPoint - _startFocalPoint);
                              _clampPositionAndScale(cropRect);
                            });
                          },
                          child: ClipRect(
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                // Layer 1: Image
                                Positioned(
                                  left: _position.dx - (_effectiveWidth * _scale) / 2.0,
                                  top: _position.dy - (_effectiveHeight * _scale) / 2.0,
                                  width: _effectiveWidth * _scale,
                                  height: _effectiveHeight * _scale,
                                  child: RotatedBox(
                                    quarterTurns: _rotationQuarters,
                                    child: Image.memory(
                                      widget.imageBytes,
                                      fit: BoxFit.fill,
                                      filterQuality: FilterQuality.medium,
                                    ),
                                  ),
                                ),

                                // Layer 2: Crop Overlay Mask & Grid
                                Positioned.fill(
                                  child: IgnorePointer(
                                    child: CustomPaint(
                                      painter: _CropOverlayPainter(cropRect: cropRect),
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

                  // ── Bottom Toolbar ───────────────────────────────────────
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: const BoxDecoration(
                      color: Color(0xFF141416),
                      border: Border(
                        top: BorderSide(color: Color(0xFF27272A), width: 1),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Rotate button
                        TextButton.icon(
                          onPressed: _onRotate,
                          icon: const Icon(Icons.rotate_90_degrees_cw, color: Colors.white70, size: 18),
                          label: const Text('Rotate', style: TextStyle(color: Colors.white70)),
                        ),

                        // Aspect ratio chips (if Free mode or switchable)
                        if (widget.targetAspectRatio == null)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildRatioChip('Free', null),
                              const SizedBox(width: 4),
                              _buildRatioChip('1:1', 1.0),
                              const SizedBox(width: 4),
                              _buildRatioChip('4:3', 4.0 / 3.0),
                              const SizedBox(width: 4),
                              _buildRatioChip('16:9', 16.0 / 9.0),
                            ],
                          ),

                        // Reset button
                        LayoutBuilder(
                          builder: (context, constraints) {
                            return TextButton.icon(
                              onPressed: () {
                                final renderBox = context.findRenderObject() as RenderBox?;
                                final size = renderBox?.size ?? const Size(600, 720);
                                final cropRect = _calculateCropBoxRect(size);
                                _onReset(cropRect);
                              },
                              icon: const Icon(Icons.refresh, color: Colors.white54, size: 18),
                              label: const Text('Reset', style: TextStyle(color: Colors.white54)),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildRatioChip(String label, double? ratio) {
    final isSelected = (_aspectRatio == null && ratio == null) ||
        (_aspectRatio != null &&
            ratio != null &&
            (_aspectRatio! - ratio).abs() < 0.05);

    return InkWell(
      onTap: () {
        setState(() {
          _aspectRatio = ratio;
          _position = Offset.zero; // re-center
        });
      },
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2563EB) : const Color(0xFF27272A),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

/// Custom painter that draws:
/// 1. Dark semi-transparent scrim cutout around [cropRect]
/// 2. White border around [cropRect]
/// 3. Rule-of-thirds grid lines
/// 4. Bold corner brackets
class _CropOverlayPainter extends CustomPainter {
  final Rect cropRect;

  _CropOverlayPainter({required this.cropRect});

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Scrim cutout
    final screenPath = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final cropPath = Path()..addRect(cropRect);
    final cutoutPath = Path.combine(PathOperation.difference, screenPath, cropPath);

    final scrimPaint = Paint()
      ..color = const Color(0xA6000000)
      ..style = PaintingStyle.fill;
    canvas.drawPath(cutoutPath, scrimPaint);

    // 2. White boundary
    final borderPaint = Paint()
      ..color = const Color(0xE6FFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawRect(cropRect, borderPaint);

    // 3. 3x3 Grid lines (Rule of thirds)
    final gridPaint = Paint()
      ..color = const Color(0x59FFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    final thirdW = cropRect.width / 3.0;
    final thirdH = cropRect.height / 3.0;

    canvas.drawLine(
      Offset(cropRect.left + thirdW, cropRect.top),
      Offset(cropRect.left + thirdW, cropRect.bottom),
      gridPaint,
    );
    canvas.drawLine(
      Offset(cropRect.left + thirdW * 2, cropRect.top),
      Offset(cropRect.left + thirdW * 2, cropRect.bottom),
      gridPaint,
    );
    canvas.drawLine(
      Offset(cropRect.left, cropRect.top + thirdH),
      Offset(cropRect.right, cropRect.top + thirdH),
      gridPaint,
    );
    canvas.drawLine(
      Offset(cropRect.left, cropRect.top + thirdH * 2),
      Offset(cropRect.right, cropRect.top + thirdH * 2),
      gridPaint,
    );

    // 4. Corner bracket handles
    final cornerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;

    const cornerLen = 18.0;

    // Top-Left
    canvas.drawLine(Offset(cropRect.left, cropRect.top), Offset(cropRect.left + cornerLen, cropRect.top), cornerPaint);
    canvas.drawLine(Offset(cropRect.left, cropRect.top), Offset(cropRect.left, cropRect.top + cornerLen), cornerPaint);

    // Top-Right
    canvas.drawLine(Offset(cropRect.right, cropRect.top), Offset(cropRect.right - cornerLen, cropRect.top), cornerPaint);
    canvas.drawLine(Offset(cropRect.right, cropRect.top), Offset(cropRect.right, cropRect.top + cornerLen), cornerPaint);

    // Bottom-Left
    canvas.drawLine(Offset(cropRect.left, cropRect.bottom), Offset(cropRect.left + cornerLen, cropRect.bottom), cornerPaint);
    canvas.drawLine(Offset(cropRect.left, cropRect.bottom), Offset(cropRect.left, cropRect.bottom - cornerLen), cornerPaint);

    // Bottom-Right
    canvas.drawLine(Offset(cropRect.right, cropRect.bottom), Offset(cropRect.right - cornerLen, cropRect.bottom), cornerPaint);
    canvas.drawLine(Offset(cropRect.right, cropRect.bottom), Offset(cropRect.right, cropRect.bottom - cornerLen), cornerPaint);
  }

  @override
  bool shouldRepaint(covariant _CropOverlayPainter oldDelegate) {
    return oldDelegate.cropRect != cropRect;
  }
}
