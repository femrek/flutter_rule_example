// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginatedListState<T> {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedListState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PaginatedListState<$T>()';
}


}

/// @nodoc
class $PaginatedListStateCopyWith<T,$Res>  {
$PaginatedListStateCopyWith(PaginatedListState<T> _, $Res Function(PaginatedListState<T>) __);
}


/// Adds pattern-matching-related methods to [PaginatedListState].
extension PaginatedListStatePatterns<T> on PaginatedListState<T> {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PaginatedListInitial<T> value)?  initial,TResult Function( PaginatedListLoading<T> value)?  loading,TResult Function( PaginatedListLoaded<T> value)?  loaded,TResult Function( PaginatedListFailure<T> value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PaginatedListInitial() when initial != null:
return initial(_that);case PaginatedListLoading() when loading != null:
return loading(_that);case PaginatedListLoaded() when loaded != null:
return loaded(_that);case PaginatedListFailure() when failure != null:
return failure(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PaginatedListInitial<T> value)  initial,required TResult Function( PaginatedListLoading<T> value)  loading,required TResult Function( PaginatedListLoaded<T> value)  loaded,required TResult Function( PaginatedListFailure<T> value)  failure,}){
final _that = this;
switch (_that) {
case PaginatedListInitial():
return initial(_that);case PaginatedListLoading():
return loading(_that);case PaginatedListLoaded():
return loaded(_that);case PaginatedListFailure():
return failure(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PaginatedListInitial<T> value)?  initial,TResult? Function( PaginatedListLoading<T> value)?  loading,TResult? Function( PaginatedListLoaded<T> value)?  loaded,TResult? Function( PaginatedListFailure<T> value)?  failure,}){
final _that = this;
switch (_that) {
case PaginatedListInitial() when initial != null:
return initial(_that);case PaginatedListLoading() when loading != null:
return loading(_that);case PaginatedListLoaded() when loaded != null:
return loaded(_that);case PaginatedListFailure() when failure != null:
return failure(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<T> items,  int currentPage,  bool hasMore,  bool isLoadingMore,  Failure? loadMoreFailure)?  loaded,TResult Function( Failure failure)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PaginatedListInitial() when initial != null:
return initial();case PaginatedListLoading() when loading != null:
return loading();case PaginatedListLoaded() when loaded != null:
return loaded(_that.items,_that.currentPage,_that.hasMore,_that.isLoadingMore,_that.loadMoreFailure);case PaginatedListFailure() when failure != null:
return failure(_that.failure);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<T> items,  int currentPage,  bool hasMore,  bool isLoadingMore,  Failure? loadMoreFailure)  loaded,required TResult Function( Failure failure)  failure,}) {final _that = this;
switch (_that) {
case PaginatedListInitial():
return initial();case PaginatedListLoading():
return loading();case PaginatedListLoaded():
return loaded(_that.items,_that.currentPage,_that.hasMore,_that.isLoadingMore,_that.loadMoreFailure);case PaginatedListFailure():
return failure(_that.failure);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<T> items,  int currentPage,  bool hasMore,  bool isLoadingMore,  Failure? loadMoreFailure)?  loaded,TResult? Function( Failure failure)?  failure,}) {final _that = this;
switch (_that) {
case PaginatedListInitial() when initial != null:
return initial();case PaginatedListLoading() when loading != null:
return loading();case PaginatedListLoaded() when loaded != null:
return loaded(_that.items,_that.currentPage,_that.hasMore,_that.isLoadingMore,_that.loadMoreFailure);case PaginatedListFailure() when failure != null:
return failure(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PaginatedListInitial<T> implements PaginatedListState<T> {
  const PaginatedListInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedListInitial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PaginatedListState<$T>.initial()';
}


}




/// @nodoc


class PaginatedListLoading<T> implements PaginatedListState<T> {
  const PaginatedListLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedListLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PaginatedListState<$T>.loading()';
}


}




/// @nodoc


class PaginatedListLoaded<T> implements PaginatedListState<T> {
  const PaginatedListLoaded({required  List<T> items, required this.currentPage, required this.hasMore, this.isLoadingMore = false, this.loadMoreFailure}): _items = items;
  

 final  List<T> _items;
 List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  int currentPage;
 final  bool hasMore;
@JsonKey() final  bool isLoadingMore;
 final  Failure? loadMoreFailure;

/// Create a copy of PaginatedListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedListLoadedCopyWith<T, PaginatedListLoaded<T>> get copyWith => _$PaginatedListLoadedCopyWithImpl<T, PaginatedListLoaded<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedListLoaded<T>&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),currentPage,hasMore,isLoadingMore,loadMoreFailure);
}

@override
String toString() {
    return 'PaginatedListState<$T>.loaded(items: $items, currentPage: $currentPage, hasMore: $hasMore, isLoadingMore: $isLoadingMore, loadMoreFailure: $loadMoreFailure)';
}


}

/// @nodoc
abstract mixin class $PaginatedListLoadedCopyWith<T,$Res> implements $PaginatedListStateCopyWith<T, $Res> {
  factory $PaginatedListLoadedCopyWith(PaginatedListLoaded<T> value, $Res Function(PaginatedListLoaded<T>) _then) = _$PaginatedListLoadedCopyWithImpl;
@useResult
$Res call({
 List<T> items, int currentPage, bool hasMore, bool isLoadingMore, Failure? loadMoreFailure
});




}
/// @nodoc
class _$PaginatedListLoadedCopyWithImpl<T,$Res>
    implements $PaginatedListLoadedCopyWith<T, $Res> {
  _$PaginatedListLoadedCopyWithImpl(this._self, this._then);

  final PaginatedListLoaded<T> _self;
  final $Res Function(PaginatedListLoaded<T>) _then;

/// Create a copy of PaginatedListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,Object? currentPage = null,Object? hasMore = null,Object? isLoadingMore = null,Object? loadMoreFailure = freezed,}) {
  return _then(PaginatedListLoaded<T>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

/// @nodoc


class PaginatedListFailure<T> implements PaginatedListState<T> {
  const PaginatedListFailure(this.failure);
  

 final  Failure failure;

/// Create a copy of PaginatedListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedListFailureCopyWith<T, PaginatedListFailure<T>> get copyWith => _$PaginatedListFailureCopyWithImpl<T, PaginatedListFailure<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedListFailure<T>&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PaginatedListState<$T>.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PaginatedListFailureCopyWith<T,$Res> implements $PaginatedListStateCopyWith<T, $Res> {
  factory $PaginatedListFailureCopyWith(PaginatedListFailure<T> value, $Res Function(PaginatedListFailure<T>) _then) = _$PaginatedListFailureCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class _$PaginatedListFailureCopyWithImpl<T,$Res>
    implements $PaginatedListFailureCopyWith<T, $Res> {
  _$PaginatedListFailureCopyWithImpl(this._self, this._then);

  final PaginatedListFailure<T> _self;
  final $Res Function(PaginatedListFailure<T>) _then;

/// Create a copy of PaginatedListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PaginatedListFailure<T>(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
