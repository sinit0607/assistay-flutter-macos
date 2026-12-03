import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qlib/qlib.dart';

class ChooseDefaultMarkerIconDialog extends QStatefulWidget {
  const ChooseDefaultMarkerIconDialog({
    super.key,
    required this.onSet,
    this.selectedValue = "",
    required this.defaultMarkerList,
  });

  final void Function(String value) onSet;
  final String selectedValue;
  final List<String> defaultMarkerList;

  @override
  State<ChooseDefaultMarkerIconDialog> createState() =>
      _ChooseDefaultMarkerIconDialogState();
}

class _ChooseDefaultMarkerIconDialogState
    extends State<ChooseDefaultMarkerIconDialog> {
  late ValueNotifier<String> selectedValue;

  @override
  void initState() {
    selectedValue = ValueNotifier<String>(widget.selectedValue);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
      elevation: 0.0,
      backgroundColor: Colors.transparent,
      child: _dialogUi(context),
    );
  }

  Widget _dialogUi(BuildContext context) {
    return Container(
      height: 500,
      width: 712,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E), // Dark background matching typical studio
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Select Marker Icon",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ValueListenableBuilder<String>(
              valueListenable: selectedValue,
              builder: (context, value, child) {
                return GridView.builder(
                  itemCount: widget.defaultMarkerList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 6,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    final markerUrl = widget.defaultMarkerList[index];
                    return _selectionItem(
                      markerUrl,
                      value,
                      onTap: (v) => selectedValue.value = v,
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white70,
                ),
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 10),
              ValueListenableBuilder<String>(
                valueListenable: selectedValue,
                builder: (context, value, child) {
                  final isSetEnabled = value.isNotEmpty;
                  return ElevatedButton(
                    onPressed: isSetEnabled
                        ? () {
                            widget.onSet(value);
                            Navigator.pop(context);
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      disabledBackgroundColor: Colors.grey,
                    ),
                    child: const Text(
                      'Set',
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _selectionItem(String animationPath, String selectedValue,
      {required void Function(String value) onTap}) {
    final isSelected = animationPath == selectedValue;
    return InkWell(
      onTap: () => onTap(animationPath),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF2D2D2D),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(
          child: SizedBox(
            height: 40,
            width: 40,
            child: animationPath.toLowerCase().endsWith('.svg')
                ? SvgPicture.network(
                    animationPath,
                    colorFilter: isSelected
                        ? const ColorFilter.mode(Colors.blue, BlendMode.srcIn)
                        : null,
                    placeholderBuilder: (context) => const Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  )
                : Image.network(
                    animationPath,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.error, color: Colors.grey),
                  ),
          ),
        ),
      ),
    );
  }
}
