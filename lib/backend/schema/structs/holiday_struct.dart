// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// DSL struct Holiday
class HolidayStruct extends BaseStruct {
  HolidayStruct({
    /// Holiday.date
    String? date,

    /// Holiday.localName
    String? localName,

    /// Holiday.name
    String? name,
  })  : _date = date,
        _localName = localName,
        _name = name;

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  set date(String? val) => _date = val;

  bool hasDate() => _date != null;

  // "localName" field.
  String? _localName;
  String get localName => _localName ?? '';
  set localName(String? val) => _localName = val;

  bool hasLocalName() => _localName != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  static HolidayStruct fromMap(Map<String, dynamic> data) => HolidayStruct(
        date: data['date'] as String?,
        localName: data['localName'] as String?,
        name: data['name'] as String?,
      );

  static HolidayStruct? maybeFromMap(dynamic data) =>
      data is Map ? HolidayStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'date': _date,
        'localName': _localName,
        'name': _name,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'date': serializeParam(
          _date,
          ParamType.String,
        ),
        'localName': serializeParam(
          _localName,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
      }.withoutNulls;

  static HolidayStruct fromSerializableMap(Map<String, dynamic> data) =>
      HolidayStruct(
        date: deserializeParam(
          data['date'],
          ParamType.String,
          false,
        ),
        localName: deserializeParam(
          data['localName'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'HolidayStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is HolidayStruct &&
        date == other.date &&
        localName == other.localName &&
        name == other.name;
  }

  @override
  int get hashCode => const ListEquality().hash([date, localName, name]);
}

HolidayStruct createHolidayStruct({
  String? date,
  String? localName,
  String? name,
}) =>
    HolidayStruct(
      date: date,
      localName: localName,
      name: name,
    );
