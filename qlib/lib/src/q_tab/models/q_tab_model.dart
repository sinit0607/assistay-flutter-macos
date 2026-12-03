import 'package:flutter/widgets.dart';
import '../widgets/q_tab_body.dart';
import '../widgets/q_tab_header.dart';

class QTab {
  final List<Widget> headerChildren;
  final List<Widget> bodyChildren;

  const QTab({
    required this.headerChildren,
    this.bodyChildren = const [],
  });
}
