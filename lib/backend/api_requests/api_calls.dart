import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start SupabaseREST Group Code

class SupabaseRESTGroup {
  static String getBaseUrl() =>
      'https://rxfhudvjgwxsvbrqlrxs.supabase.co/rest/v1';
  static Map<String, String> headers = {
    'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
    'Content-Type': 'application/json',
  };
  static GetNotesCall getNotesCall = GetNotesCall();
  static GetTasksCall getTasksCall = GetTasksCall();
  static GetSketchesCall getSketchesCall = GetSketchesCall();
}

class GetNotesCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = SupabaseRESTGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetNotes',
      apiUrl: '${baseUrl}/notes?select=*&order=pinned.desc,updated_at.desc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetTasksCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = SupabaseRESTGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetTasks',
      apiUrl: '${baseUrl}/tasks?select=*&order=done.asc,due_date.asc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetSketchesCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = SupabaseRESTGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetSketches',
      apiUrl: '${baseUrl}/sketches?select=*&order=created_at.desc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End SupabaseREST Group Code

/// Start NagerDateAPI Group Code

class NagerDateAPIGroup {
  static String getBaseUrl() => 'https://date.nager.at';
  static Map<String, String> headers = {};
  static GetHolidaysCall getHolidaysCall = GetHolidaysCall();
}

class GetHolidaysCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = NagerDateAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetHolidays',
      apiUrl: '${baseUrl}/api/v3/PublicHolidays/2026/MX',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End NagerDateAPI Group Code

/// Start SupabaseAuthREST Group Code

class SupabaseAuthRESTGroup {
  static String getBaseUrl() =>
      'https://rxfhudvjgwxsvbrqlrxs.supabase.co/rest/v1';
  static Map<String, String> headers = {
    'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
    'Content-Type': 'application/json',
  };
  static GetNotesAuthCall getNotesAuthCall = GetNotesAuthCall();
  static GetTasksAuthCall getTasksAuthCall = GetTasksAuthCall();
  static GetSketchesAuthCall getSketchesAuthCall = GetSketchesAuthCall();
}

class GetNotesAuthCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = SupabaseAuthRESTGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetNotesAuth',
      apiUrl: '${baseUrl}/notes?select=*&order=pinned.desc,updated_at.desc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetTasksAuthCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = SupabaseAuthRESTGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetTasksAuth',
      apiUrl: '${baseUrl}/tasks?select=*&order=done.asc,due_date.asc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetSketchesAuthCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = SupabaseAuthRESTGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetSketchesAuth',
      apiUrl: '${baseUrl}/sketches?select=*&order=created_at.desc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End SupabaseAuthREST Group Code

/// Start NagerHolidaysAPI Group Code

class NagerHolidaysAPIGroup {
  static String getBaseUrl() => 'https://date.nager.at';
  static Map<String, String> headers = {};
  static GetHolidaysV2Call getHolidaysV2Call = GetHolidaysV2Call();
}

class GetHolidaysV2Call {
  Future<ApiCallResponse> call() async {
    final baseUrl = NagerHolidaysAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetHolidaysV2',
      apiUrl: '${baseUrl}/api/v3/PublicHolidays/2026/MX',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End NagerHolidaysAPI Group Code

/// Start SupabaseRefresh Group Code

class SupabaseRefreshGroup {
  static String getBaseUrl() =>
      'https://rxfhudvjgwxsvbrqlrxs.supabase.co/rest/v1';
  static Map<String, String> headers = {
    'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
    'Content-Type': 'application/json',
  };
  static GetTasksRCall getTasksRCall = GetTasksRCall();
  static GetSketchesRCall getSketchesRCall = GetSketchesRCall();
}

class GetTasksRCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = SupabaseRefreshGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetTasksR',
      apiUrl: '${baseUrl}/tasks?select=*&order=done.asc,due_date.asc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetSketchesRCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = SupabaseRefreshGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetSketchesR',
      apiUrl: '${baseUrl}/sketches?select=*&order=created_at.desc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End SupabaseRefresh Group Code

/// Start TasksV5API Group Code

class TasksV5APIGroup {
  static String getBaseUrl() =>
      'https://rxfhudvjgwxsvbrqlrxs.supabase.co/rest/v1';
  static Map<String, String> headers = {
    'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
    'Content-Type': 'application/json',
  };
  static GetTasksV5Call getTasksV5Call = GetTasksV5Call();
}

class GetTasksV5Call {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = TasksV5APIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetTasksV5',
      apiUrl: '${baseUrl}/tasks?select=*&order=done.asc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End TasksV5API Group Code

/// Start HolidaysV4API Group Code

class HolidaysV4APIGroup {
  static String getBaseUrl() => 'https://date.nager.at';
  static Map<String, String> headers = {};
  static GetHolidaysV4Call getHolidaysV4Call = GetHolidaysV4Call();
}

class GetHolidaysV4Call {
  Future<ApiCallResponse> call() async {
    final baseUrl = HolidaysV4APIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetHolidaysV4',
      apiUrl: '${baseUrl}/api/v3/PublicHolidays/2026/MX',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End HolidaysV4API Group Code

/// Start TasksV6API Group Code

class TasksV6APIGroup {
  static String getBaseUrl() =>
      'https://rxfhudvjgwxsvbrqlrxs.supabase.co/rest/v1';
  static Map<String, String> headers = {
    'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
    'Content-Type': 'application/json',
  };
  static GetTasksPendingCall getTasksPendingCall = GetTasksPendingCall();
  static GetTasksDoneCall getTasksDoneCall = GetTasksDoneCall();
}

class GetTasksPendingCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = TasksV6APIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetTasksPending',
      apiUrl: '${baseUrl}/tasks?select=*&done=eq.false&order=created_at.desc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetTasksDoneCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = TasksV6APIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetTasksDone',
      apiUrl: '${baseUrl}/tasks?select=*&done=eq.true&order=created_at.desc',
      callType: ApiCallType.GET,
      headers: {
        'apikey': 'sb_publishable_hrut-WHbtSgWMRHRfmDV-w_UEdqSmHe',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End TasksV6API Group Code

/// Start HolidaysV5API Group Code

class HolidaysV5APIGroup {
  static String getBaseUrl() => 'https://date.nager.at';
  static Map<String, String> headers = {};
  static GetHolidaysV5Call getHolidaysV5Call = GetHolidaysV5Call();
}

class GetHolidaysV5Call {
  Future<ApiCallResponse> call() async {
    final baseUrl = HolidaysV5APIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetHolidaysV5',
      apiUrl: '${baseUrl}/api/v3/PublicHolidays/2026/MX',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End HolidaysV5API Group Code

/// Start HolidaysV6API Group Code

class HolidaysV6APIGroup {
  static String getBaseUrl() => 'https://date.nager.at';
  static Map<String, String> headers = {};
  static GetHolidaysV6Call getHolidaysV6Call = GetHolidaysV6Call();
}

class GetHolidaysV6Call {
  Future<ApiCallResponse> call() async {
    final baseUrl = HolidaysV6APIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'GetHolidaysV6',
      apiUrl: '${baseUrl}/api/v3/PublicHolidays/2026/MX',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End HolidaysV6API Group Code

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}
