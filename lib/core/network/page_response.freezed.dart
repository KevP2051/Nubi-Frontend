part of 'page_response.dart';

T _$identity<T>(T value) => value;

mixin _$PageResponse<T> {

 List<T> get content; int get page; int get size; int get totalElements; int get totalPages; bool get first; bool get last;

@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageResponseCopyWith<T, PageResponse<T>> get copyWith => _$PageResponseCopyWithImpl<T, PageResponse<T>>(this as PageResponse<T>, _$identity);

  Map<String, dynamic> toJson(Object? Function(T) toJsonT);

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageResponse<T>&&const DeepCollectionEquality().equals(other.content, content)&&(identical(other.page, page) || other.page == page)&&(identical(other.size, size) || other.size == size)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.first, first) || other.first == first)&&(identical(other.last, last) || other.last == last));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(content),page,size,totalElements,totalPages,first,last);

@override
String toString() {
  return 'PageResponse<$T>(content: $content, page: $page, size: $size, totalElements: $totalElements, totalPages: $totalPages, first: $first, last: $last)';
}

}

abstract mixin class $PageResponseCopyWith<T,$Res>  {
  factory $PageResponseCopyWith(PageResponse<T> value, $Res Function(PageResponse<T>) _then) = _$PageResponseCopyWithImpl;
@useResult
$Res call({
 List<T> content, int page, int size, int totalElements, int totalPages, bool first, bool last
});

}

class _$PageResponseCopyWithImpl<T,$Res>
    implements $PageResponseCopyWith<T, $Res> {
  _$PageResponseCopyWithImpl(this._self, this._then);

  final PageResponse<T> _self;
  final $Res Function(PageResponse<T>) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? page = null,Object? size = null,Object? totalElements = null,Object? totalPages = null,Object? first = null,Object? last = null,}) {
  return _then(_self.copyWith(
content: null == content ? _self.content : content
as List<T>,page: null == page ? _self.page : page
as int,size: null == size ? _self.size : size
as int,totalElements: null == totalElements ? _self.totalElements : totalElements
as int,totalPages: null == totalPages ? _self.totalPages : totalPages
as int,first: null == first ? _self.first : first
as bool,last: null == last ? _self.last : last
as bool,
  ));
}

}

extension PageResponsePatterns<T> on PageResponse<T> {

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageResponse<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageResponse<T> value)  $default,){
final _that = this;
switch (_that) {
case _PageResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageResponse<T> value)?  $default,){
final _that = this;
switch (_that) {
case _PageResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> content,  int page,  int size,  int totalElements,  int totalPages,  bool first,  bool last)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageResponse() when $default != null:
return $default(_that.content,_that.page,_that.size,_that.totalElements,_that.totalPages,_that.first,_that.last);case _:
  return orElse();

}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> content,  int page,  int size,  int totalElements,  int totalPages,  bool first,  bool last)  $default,) {final _that = this;
switch (_that) {
case _PageResponse():
return $default(_that.content,_that.page,_that.size,_that.totalElements,_that.totalPages,_that.first,_that.last);case _:
  throw StateError('Unexpected subclass');

}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> content,  int page,  int size,  int totalElements,  int totalPages,  bool first,  bool last)?  $default,) {final _that = this;
switch (_that) {
case _PageResponse() when $default != null:
return $default(_that.content,_that.page,_that.size,_that.totalElements,_that.totalPages,_that.first,_that.last);case _:
  return null;

}
}

}

@JsonSerializable(genericArgumentFactories: true)

class _PageResponse<T> implements PageResponse<T> {
  const _PageResponse({required final  List<T> content, required this.page, required this.size, required this.totalElements, required this.totalPages, required this.first, required this.last}): _content = content;
  factory _PageResponse.fromJson(Map<String, dynamic> json,T Function(Object?) fromJsonT) => _$PageResponseFromJson(json,fromJsonT);

 final  List<T> _content;
@override List<T> get content {
  if (_content is EqualUnmodifiableListView) return _content;

  return EqualUnmodifiableListView(_content);
}

@override final  int page;
@override final  int size;
@override final  int totalElements;
@override final  int totalPages;
@override final  bool first;
@override final  bool last;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageResponseCopyWith<T, _PageResponse<T>> get copyWith => __$PageResponseCopyWithImpl<T, _PageResponse<T>>(this, _$identity);

@override
Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
  return _$PageResponseToJson<T>(this, toJsonT);
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageResponse<T>&&const DeepCollectionEquality().equals(other._content, _content)&&(identical(other.page, page) || other.page == page)&&(identical(other.size, size) || other.size == size)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.first, first) || other.first == first)&&(identical(other.last, last) || other.last == last));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_content),page,size,totalElements,totalPages,first,last);

@override
String toString() {
  return 'PageResponse<$T>(content: $content, page: $page, size: $size, totalElements: $totalElements, totalPages: $totalPages, first: $first, last: $last)';
}

}

abstract mixin class _$PageResponseCopyWith<T,$Res> implements $PageResponseCopyWith<T, $Res> {
  factory _$PageResponseCopyWith(_PageResponse<T> value, $Res Function(_PageResponse<T>) _then) = __$PageResponseCopyWithImpl;
@override @useResult
$Res call({
 List<T> content, int page, int size, int totalElements, int totalPages, bool first, bool last
});

}

class __$PageResponseCopyWithImpl<T,$Res>
    implements _$PageResponseCopyWith<T, $Res> {
  __$PageResponseCopyWithImpl(this._self, this._then);

  final _PageResponse<T> _self;
  final $Res Function(_PageResponse<T>) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? page = null,Object? size = null,Object? totalElements = null,Object? totalPages = null,Object? first = null,Object? last = null,}) {
  return _then(_PageResponse<T>(
content: null == content ? _self._content : content
as List<T>,page: null == page ? _self.page : page
as int,size: null == size ? _self.size : size
as int,totalElements: null == totalElements ? _self.totalElements : totalElements
as int,totalPages: null == totalPages ? _self.totalPages : totalPages
as int,first: null == first ? _self.first : first
as bool,last: null == last ? _self.last : last
as bool,
  ));
}

}