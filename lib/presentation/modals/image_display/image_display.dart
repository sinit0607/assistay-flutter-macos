import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/modals/image_display/image_display_bloc.dart';
import 'package:qlib/qlib.dart';

import 'mobile/image_display_mobile.dart';
import 'tablet/image_display_tablet.dart';
import 'desktop/image_display_desktop.dart';

class ImageDisplay extends StatelessWidget {
  const ImageDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<ImageDisplayBloc>(
      create: (context) => ImageDisplayBloc(),
      child: ResponsiveLayout(
        mobile: (_) => const ImageDisplayMobile(),
        tablet: (_) => const ImageDisplayTablet(),
        desktop: (_) => const ImageDisplayDesktop(),
      ),
    );
  }
}

