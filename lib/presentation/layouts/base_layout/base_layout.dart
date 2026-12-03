import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

abstract class Layout extends StatelessWidget {
  const Layout({super.key});

  Widget buildBody(BuildContext context);

  @override
  Widget build(BuildContext context) {
    // No backgroundColor here on purpose: Scaffold then falls back to
    // Theme.of(context).scaffoldBackgroundColor, which carries the CMS palette's
    // page-background variable. This used to be hardcoded to Colors.white, and
    // because routes.dart wraps EVERY route in this layout, that white sat behind
    // the whole app and painted over the design's page colour. On a dark palette
    // every area a node did not fill itself came out white.
    return Scaffold(
      body: Overlay(
        initialEntries: [
          OverlayEntry(
            builder: (overlayContext) => QLayoutOverlayScope(
              overlayState: Overlay.of(overlayContext),
              child: SafeArea(
                bottom: defaultTargetPlatform != TargetPlatform.iOS,
                child: buildBody(overlayContext),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BaseLayout extends Layout {
  final Widget body;

  const BaseLayout({super.key, required this.body});

  @override
  Widget buildBody(BuildContext context) {
    return body;
  }
}