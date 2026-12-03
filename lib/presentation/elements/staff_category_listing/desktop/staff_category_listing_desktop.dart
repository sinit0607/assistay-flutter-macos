import 'package:flutter/widgets.dart' hide FormState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlib/qlib.dart';
import 'staff_category_listing_scene.dart';
import 'package:kuick_studio_export_flutter/state/elements/staff_category_listing/staff_category_listing_bloc.dart';

class StaffCategoryListingDesktop extends StatelessWidget {
  const StaffCategoryListingDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return QBlocSelector<StaffCategoryListingBloc, StaffCategoryListingState, Scene>(
      selector: (state) => state.currentScene,
      builder: (context, currentScene) {
        switch (currentScene) {
          case Scene.staffCategoryListingScene:
            return const StaffCategoryListingSceneDesktop();
          default:
            return const StaffCategoryListingSceneDesktop();
        }
      },
    );
  }
}
