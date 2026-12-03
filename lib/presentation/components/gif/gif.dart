import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/components/gif/gif_bloc.dart';
import 'mobile/gif_mobile.dart';
import 'tablet/gif_tablet.dart';
import 'desktop/gif_desktop.dart';
import 'package:qlib/qlib.dart';

class Gif extends StatelessWidget {
  const Gif({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<GifBloc>(
      create: (context) => GifBloc(),
      child: ResponsiveLayout(
        mobile: (_) => GifMobile(),
        tablet: (_) => GifTablet(),
        desktop: (_) => GifDesktop(),
      ),
    );
  }
}

