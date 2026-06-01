// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// DSL struct TaskRow
class TaskRowStruct extends BaseStruct {
  TaskRowStruct({
    /// TaskRow.id
    String? id,

    /// TaskRow.title
    String? title,

    /// TaskRow.done
    bool? done,

    /// TaskRow.due_date
    String? dueDate,
  })  : _id = id,
        _title = title,
        _done = done,
        _dueDate = dueDate;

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

  static TaskRowStruct fromMap(Map<String, dynamic> data) => TaskRowStruct(
        id: data['id'] as String?,
        title: data['title'] as String?,
        done: data['done'] as bool?,
        dueDate: data['due_date'] as String?,
      );

  static TaskRowStruct? maybeFromMap(dynamic data) =>
      data is Map ? TaskRowStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'title': _title,
        'done': _done,
        'due_date': _dueDate,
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
      }.withoutNulls;

  static TaskRowStruct fromSerializableMap(Map<String, dynamic> data) =>
      TaskRowStruct(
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
      );

  @override
  String toString() => 'TaskRowStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TaskRowStruct &&
        id == other.id &&
        title == other.title &&
        done == other.done &&
        dueDate == other.dueDate;
  }

  @override
  int get hashCode => const ListEquality().hash([id, title, done, dueDate]);
}

TaskRowStruct createTaskRowStruct({
  String? id,
  String? title,
  bool? done,
  String? dueDate,
}) =>
    TaskRowStruct(
      id: id,
      title: title,
      done: done,
      dueDate: dueDate,
    );
