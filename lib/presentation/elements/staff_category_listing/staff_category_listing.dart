import 'package:flutter/widgets.dart';
import 'package:kuick_studio_export_flutter/presentation/utils/responsive_layout.dart';
import 'package:kuick_studio_export_flutter/state/elements/staff_category_listing/staff_category_listing_bloc.dart';
import 'mobile/staff_category_listing_mobile.dart';
import 'tablet/staff_category_listing_tablet.dart';
import 'desktop/staff_category_listing_desktop.dart';
import 'package:kuick_studio_export_flutter/state/elements/staff_category_listing/models/stuff_list_categories.dart';
export 'package:kuick_studio_export_flutter/state/elements/staff_category_listing/models/stuff_list_categories.dart';
import 'package:qlib/qlib.dart';

class StaffCategoryListing extends StatefulWidget {
  final List<StuffListCategories>? stuffListCategories;

  const StaffCategoryListing({
    super.key,
    this.stuffListCategories,
  });

  @override
  State<StaffCategoryListing> createState() => _StaffCategoryListingState();
}

class _StaffCategoryListingState extends State<StaffCategoryListing> {
  late final StaffCategoryListingBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = StaffCategoryListingBloc(
      initialStuffListCategories: widget.stuffListCategories,
    );
  }

  @override
  void didUpdateWidget(covariant StaffCategoryListing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.stuffListCategories != oldWidget.stuffListCategories) {
      _bloc.add(StaffCategoryListingStuffListCategoriesEvent(widget.stuffListCategories as dynamic));
    }
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return QBlocProvider<StaffCategoryListingBloc>.value(
      value: _bloc,
      child: ResponsiveLayout(
        mobile: (_) => StaffCategoryListingMobile(),
        tablet: (_) => StaffCategoryListingTablet(),
        desktop: (_) => StaffCategoryListingDesktop(),
      ),
    );
  }
}

