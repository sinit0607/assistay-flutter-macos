part of 'category_bloc.dart';


abstract class CategoryEvent extends Equatable {
const CategoryEvent();

@override
List<Object?> get props => [];
  }


    class CategoryCurrentSceneEvent extends CategoryEvent {
    final Scene? value;

    const CategoryCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

