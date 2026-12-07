// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginatedPage<T> {

 List<T> get items; int get page; bool get hasMore;
/// Create a copy of PaginatedPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedPageCopyWith<T, PaginatedPage<T>> get copyWith => _$PaginatedPageCopyWithImpl<T, PaginatedPage<T>>(this as PaginatedPage<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PaginatedPage<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedPage<T>&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore));
}


@override
int get hashCode {
  final _this = this as PaginatedPage<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.page,_this.hasMore);
}

@override
String toString() {
  final _this = this as PaginatedPage<T>;
  return 'PaginatedPage<$T>(items: ${_this.items}, page: ${_this.page}, hasMore: ${_this.hasMore})';
}


}

/// @nodoc
abstract mixin class $PaginatedPageCopyWith<T,$Res>  {
  factory $PaginatedPageCopyWith(PaginatedPage<T> value, $Res Function(PaginatedPage<T>) _then) = _$PaginatedPageCopyWithImpl;
@useResult
$Res call({
 List<T> items, int page, bool hasMore
});




}
/// @nodoc
class _$PaginatedPageCopyWithImpl<T,$Res>
    implements $PaginatedPageCopyWith<T, $Res> {
  _$PaginatedPageCopyWithImpl(this._self, this._then);

  final PaginatedPage<T> _self;
  final $Res Function(PaginatedPage<T>) _then;

/// Create a copy of PaginatedPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? hasMore = null,}) {
  return _then(PaginatedPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedPage].
extension PaginatedPagePatterns<T> on PaginatedPage<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedPage<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedPage() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedPage<T> value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedPage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedPage<T> value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedPage() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> items,  int page,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedPage() when $default != null:
return $default(_that.items,_that.page,_that.hasMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> items,  int page,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _PaginatedPage():
return $default(_that.items,_that.page,_that.hasMore);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> items,  int page,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedPage() when $default != null:
return $default(_that.items,_that.page,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc


class _PaginatedPage<T> implements PaginatedPage<T> {
  const _PaginatedPage({required  List<T> items, required this.page, required this.hasMore}): _items = items;
  

 final  List<T> _items;
@override List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int page;
@override final  bool hasMore;

/// Create a copy of PaginatedPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedPageCopyWith<T, _PaginatedPage<T>> get copyWith => __$PaginatedPageCopyWithImpl<T, _PaginatedPage<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedPage<T>&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,hasMore);
}

@override
String toString() {
    return 'PaginatedPage<$T>(items: $items, page: $page, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$PaginatedPageCopyWith<T,$Res> implements $PaginatedPageCopyWith<T, $Res> {
  factory _$PaginatedPageCopyWith(_PaginatedPage<T> value, $Res Function(_PaginatedPage<T>) _then) = __$PaginatedPageCopyWithImpl;
@override @useResult
$Res call({
 List<T> items, int page, bool hasMore
});




}
/// @nodoc
class __$PaginatedPageCopyWithImpl<T,$Res>
    implements _$PaginatedPageCopyWith<T, $Res> {
  __$PaginatedPageCopyWithImpl(this._self, this._then);

  final _PaginatedPage<T> _self;
  final $Res Function(_PaginatedPage<T>) _then;

/// Create a copy of PaginatedPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? hasMore = null,}) {
  return _then(_PaginatedPage<T>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
