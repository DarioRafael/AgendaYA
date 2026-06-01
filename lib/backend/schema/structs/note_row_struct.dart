// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// DSL struct NoteRow
class NoteRowStruct extends BaseStruct {
  NoteRowStruct({
    /// NoteRow.id
    String? id,

    /// NoteRow.title
    String? title,

    /// NoteRow.content
    String? content,

    /// NoteRow.color
    String? color,

    /// NoteRow.pinned
    bool? pinned,

    /// NoteRow.updated_at
    String? updatedAt,
  })  : _id = id,
        _title = title,
        _content = content,
        _color = color,
        _pinned = pinned,
        _updatedAt = updatedAt;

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

  // "content" field.
  String? _content;
  String get content => _content ?? '';
  set content(String? val) => _content = val;

  bool hasContent() => _content != null;

  // "color" field.
  String? _color;
  String get color => _color ?? '';
  set color(String? val) => _color = val;

  bool hasColor() => _color != null;

  // "pinned" field.
  bool? _pinned;
  bool get pinned => _pinned ?? false;
  set pinned(bool? val) => _pinned = val;

  bool hasPinned() => _pinned != null;

  // "updated_at" field.
  String? _updatedAt;
  String get updatedAt => _updatedAt ?? '';
  set updatedAt(String? val) => _updatedAt = val;

  bool hasUpdatedAt() => _updatedAt != null;

  static NoteRowStruct fromMap(Map<String, dynamic> data) => NoteRowStruct(
        id: data['id'] as String?,
        title: data['title'] as String?,
        content: data['content'] as String?,
        color: data['color'] as String?,
        pinned: data['pinned'] as bool?,
        updatedAt: data['updated_at'] as String?,
      );

  static NoteRowStruct? maybeFromMap(dynamic data) =>
      data is Map ? NoteRowStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'title': _title,
        'content': _content,
        'color': _color,
        'pinned': _pinned,
        'updated_at': _updatedAt,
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
        'content': serializeParam(
          _content,
          ParamType.String,
        ),
        'color': serializeParam(
          _color,
          ParamType.String,
        ),
        'pinned': serializeParam(
          _pinned,
          ParamType.bool,
        ),
        'updated_at': serializeParam(
          _updatedAt,
          ParamType.String,
        ),
      }.withoutNulls;

  static NoteRowStruct fromSerializableMap(Map<String, dynamic> data) =>
      NoteRowStruct(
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
        content: deserializeParam(
          data['content'],
          ParamType.String,
          false,
        ),
        color: deserializeParam(
          data['color'],
          ParamType.String,
          false,
        ),
        pinned: deserializeParam(
          data['pinned'],
          ParamType.bool,
          false,
        ),
        updatedAt: deserializeParam(
          data['updated_at'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'NoteRowStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is NoteRowStruct &&
        id == other.id &&
        title == other.title &&
        content == other.content &&
        color == other.color &&
        pinned == other.pinned &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, title, content, color, pinned, updatedAt]);
}

NoteRowStruct createNoteRowStruct({
  String? id,
  String? title,
  String? content,
  String? color,
  bool? pinned,
  String? updatedAt,
}) =>
    NoteRowStruct(
      id: id,
      title: title,
      content: content,
      color: color,
      pinned: pinned,
      updatedAt: updatedAt,
    );
