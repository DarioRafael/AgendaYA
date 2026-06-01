// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// DSL struct TaskRowV3
class TaskRowV3Struct extends BaseStruct {
  TaskRowV3Struct({
    /// TaskRowV3.id
    String? id,

    /// TaskRowV3.title
    String? title,

    /// TaskRowV3.done
    bool? done,

    /// TaskRowV3.due_date
    String? dueDate,

    /// TaskRowV3.importance
    String? importance,

    /// TaskRowV3.description
    String? description,
  })  : _id = id,
        _title = title,
        _done = done,
        _dueDate = dueDate,
        _importance = importance,
        _description = description;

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

  // "done" field.
  bool? _done;
  bool get done => _done ?? false;
  set done(bool? val) => _done = val;

  bool hasDone() => _done != null;

  // "due_date" field.
  String? _dueDate;
  String get dueDate => _dueDate ?? '';
  set dueDate(String? val) => _dueDate = val;

  bool hasDueDate() => _dueDate != null;

  // "importance" field.
  String? _importance;
  String get importance => _importance ?? '';
  set importance(String? val) => _importance = val;

  bool hasImportance() => _importance != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  static TaskRowV3Struct fromMap(Map<String, dynamic> data) => TaskRowV3Struct(
        id: data['id'] as String?,
        title: data['title'] as String?,
        done: data['done'] as bool?,
        dueDate: data['due_date'] as String?,
        importance: data['importance'] as String?,
        description: data['description'] as String?,
      );

  static TaskRowV3Struct? maybeFromMap(dynamic data) => data is Map
      ? TaskRowV3Struct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'title': _title,
        'done': _done,
        'due_date': _dueDate,
        'importance': _importance,
        'description': _description,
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
        'done': serializeParam(
          _done,
          ParamType.bool,
        ),
        'due_date': serializeParam(
          _dueDate,
          ParamType.String,
        ),
        'importance': serializeParam(
          _importance,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
      }.withoutNulls;

  static TaskRowV3Struct fromSerializableMap(Map<String, dynamic> data) =>
      TaskRowV3Struct(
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
        done: deserializeParam(
          data['done'],
          ParamType.bool,
          false,
        ),
        dueDate: deserializeParam(
          data['due_date'],
          ParamType.String,
          false,
        ),
        importance: deserializeParam(
          data['importance'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'TaskRowV3Struct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TaskRowV3Struct &&
        id == other.id &&
        title == other.title &&
        done == other.done &&
        dueDate == other.dueDate &&
        importance == other.importance &&
        description == other.description;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, title, done, dueDate, importance, description]);
}

TaskRowV3Struct createTaskRowV3Struct({
  String? id,
  String? title,
  bool? done,
  String? dueDate,
  String? importance,
  String? description,
}) =>
    TaskRowV3Struct(
      id: id,
      title: title,
      done: done,
      dueDate: dueDate,
      importance: importance,
      description: description,
    );
