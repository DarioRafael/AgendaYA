// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// DSL struct SketchRow
class SketchRowStruct extends BaseStruct {
  SketchRowStruct({
    /// SketchRow.id
    String? id,

    /// SketchRow.title
    String? title,

    /// SketchRow.image_url
    String? imageUrl,
  })  : _id = id,
        _title = title,
        _imageUrl = imageUrl;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "image_url" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  set imageUrl(String? val) => _imageUrl = val;

  bool hasImageUrl() => _imageUrl != null;

  static SketchRowStruct fromMap(Map<String, dynamic> data) => SketchRowStruct(
        id: data['id'] as String?,
        title: data['title'] as String?,
        imageUrl: data['image_url'] as String?,
      );

  static SketchRowStruct? maybeFromMap(dynamic data) => data is Map
      ? SketchRowStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'title': _title,
        'image_url': _imageUrl,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'image_url': serializeParam(
          _imageUrl,
          ParamType.String,
        ),
      }.withoutNulls;

  static SketchRowStruct fromSerializableMap(Map<String, dynamic> data) =>
      SketchRowStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        imageUrl: deserializeParam(
          data['image_url'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SketchRowStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SketchRowStruct &&
        id == other.id &&
        title == other.title &&
        imageUrl == other.imageUrl;
  }

  @override
  int get hashCode => const ListEquality().hash([id, title, imageUrl]);
}

SketchRowStruct createSketchRowStruct({
  String? id,
  String? title,
  String? imageUrl,
}) =>
    SketchRowStruct(
      id: id,
      title: title,
      imageUrl: imageUrl,
    );
