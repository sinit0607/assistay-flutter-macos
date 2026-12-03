part of 'staff_category_listing_bloc.dart';


abstract class StaffCategoryListingEvent extends Equatable {
const StaffCategoryListingEvent();

@override
List<Object?> get props => [];
  }


    class StaffCategoryListingCurrentSceneEvent extends StaffCategoryListingEvent {
    final Scene? value;

    const StaffCategoryListingCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class StaffCategoryListingStuffListCategoriesEvent extends StaffCategoryListingEvent {
    final List<StuffListCategories>? value;

    const StaffCategoryListingStuffListCategoriesEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

