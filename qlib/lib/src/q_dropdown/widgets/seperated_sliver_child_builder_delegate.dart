part of 'kuick_dropdown_button.dart';

class SeparatedSliverChildBuilderDelegate extends SliverChildBuilderDelegate {
  SeparatedSliverChildBuilderDelegate({
    required IndexedWidgetBuilder itemBuilder,
    required int itemCount,
    required IndexedWidgetBuilder separatorBuilder,
    bool addAutomaticKeepAlives = true,
    bool addRepaintBoundaries = true,
    bool addSemanticIndexes = true,
    ChildIndexGetter? findChildIndexCallback,
  }) : super(
         (BuildContext context, int index) {
           final itemIndex = index ~/ 2;
           if (index.isEven) {
             return itemBuilder(context, itemIndex);
           }
           final widget = separatorBuilder(context, itemIndex);
           return widget;
         },
         findChildIndexCallback: findChildIndexCallback,
         childCount: computeActualChildCount(itemCount),
         addAutomaticKeepAlives: addAutomaticKeepAlives,
         addRepaintBoundaries: addRepaintBoundaries,
         addSemanticIndexes: addSemanticIndexes,
         semanticIndexCallback: (Widget _, int index) {
           return index.isEven ? index ~/ 2 : null;
         },
       );

  static int computeActualChildCount(int itemCount) {
    return math.max(0, itemCount * 2 - 1);
  }
}
