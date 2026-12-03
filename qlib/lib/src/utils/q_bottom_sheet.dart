import 'package:flutter/material.dart';

class QBottomSheet {
  static void show(BuildContext context, Widget view) {
    final rootNav = Navigator.of(context, rootNavigator: true);
    final route = ModalBottomSheetRoute<void>(
      builder: (context) => SafeArea(child: view),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
    rootNav.push(route);
  }

  static void dismiss(BuildContext context) {
    final nav = Navigator.of(context, rootNavigator: true);
    if (nav.canPop()) {
      nav.pop();
    }
  }
}
