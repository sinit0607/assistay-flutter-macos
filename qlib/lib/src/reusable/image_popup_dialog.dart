import 'package:flutter/material.dart';

import '../../qlib.dart';

void showImagePopup({required BuildContext context, required int initialIndex, required List<QWidget> children}) {
  showDialog(
    context: context,
    builder: (context) {
      return _ImagePopupDialog(
        initialIndex: initialIndex,
        children: children,
      );
    },
  );
}

class _ImagePopupDialog extends StatefulWidget {
  final int initialIndex;
  final List<QWidget> children;

  const _ImagePopupDialog({super.key,
    required this.initialIndex,
    required this.children,
  });

  @override
  _ImagePopupDialogState createState() => _ImagePopupDialogState();
}

class _ImagePopupDialogState extends State<_ImagePopupDialog> {
  late int _currentIndex;
  late PageController _controller;
  bool _showLeftArrow = false;
  bool _showRightArrow = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _controller = PageController(initialPage: widget.initialIndex);
    _updateArrowVisibility();
  }

  void _updateArrowVisibility() {
    setState(() {
      _showLeftArrow = _currentIndex > 0;
      _showRightArrow = _currentIndex < widget.children.length - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: EdgeInsets.zero,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Backdrop
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              color: Colors.black.withValues(alpha: 0.9),
            ),
          ),
          // Carousel
          PageView.builder(
            controller: _controller,
            itemCount: widget.children.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
                _updateArrowVisibility();
              });
            },
            itemBuilder: (context, index) {
              return Center(
                child: SingleChildScrollView(
                  child: widget.children[index],
                ),
              );
            },
          ),
          // Close Icon
          Positioned(
            top: 30,
            right: 20,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: QImage(
                imageUrl:
                "https://imgcdn.kuick.com/cms/icon/quick-studio-icon-library/interface/solid/remove.svg",
                pseudoState: QPseudoState(normal: QPseudoStateStyle(dimension: QDimension(width: "50px", height: "50px"))),
                fit: "contain",
              ),
            ),
          ),
          // Left Icon
          if (_showLeftArrow)
            Positioned(
              left: 20,
              top: 0,
              bottom: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    _controller.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: QImage(
                    imageUrl:
                    "https://imgcdn.kuick.com/cms-designer/cms_icon_set/kuick_studio_icon/dark/gallery/left-white-arrow.svg",
                    pseudoState: QPseudoState(normal: QPseudoStateStyle(dimension: QDimension(width: "50px", height: "50px"))),
                    fit: "contain",
                  ),
                ),
              ),
            ),
          // Right Icon
          if (_showRightArrow)
            Positioned(
              right: 20,
              top: 0,
              bottom: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: QImage(
                    imageUrl:
                    "https://imgcdn.kuick.com/cms-designer/cms_icon_set/kuick_studio_icon/dark/gallery/right-white-arrow.svg",
                    pseudoState: QPseudoState(normal: QPseudoStateStyle(dimension: QDimension(width: "50px", height: "50px"))),
                    fit: "contain",
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}