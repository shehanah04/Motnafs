import 'dart:convert';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start PersonalityTestaAPI Group Code

class PersonalityTestaAPIGroup {
  static String getBaseUrl() => 'https://api.devil.ai/v1';
  static Map<String, String> headers = {
    'Authorization': 'Bearer 994f60-4eed3b-b3a557-ed4283',
  };
  static CreateTestCall createTestCall = CreateTestCall();
  static GetResultCall getResultCall = GetResultCall();
}

class CreateTestCall {
  Future<ApiCallResponse> call({
    String? nameOfTester = '',
  }) async {
    final baseUrl = PersonalityTestaAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Create Test',
      apiUrl: '${baseUrl}/new_test',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer 994f60-4eed3b-b3a557-ed4283',
      },
      params: {
        'api_key': "994f60-4eed3b-b3a557-ed4283",
        'name_of_tester': nameOfTester,
        'lang': "ar",
        'company_name': "متنفس",
        'completed_message': "تم إكمال الاختبار بنجاح",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? testURL(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.test_url''',
      ));
  String? testID(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.test_id''',
      ));
}

class GetResultCall {
  Future<ApiCallResponse> call({
    String? testId = '',
  }) async {
    final baseUrl = PersonalityTestaAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Get Result',
      apiUrl: '${baseUrl}/check_test',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer 994f60-4eed3b-b3a557-ed4283',
      },
      params: {
        'api_key': "994f60-4eed3b-b3a557-ed4283",
        'test_id': testId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? type(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.prediction''',
      ));
}

/// End PersonalityTestaAPI Group Code

/// Start SendEmail Group Code

class SendEmailGroup {
  static String getBaseUrl({
    String? userEmail = '',
  }) =>
      'https://api.sendgrid.com/v3/mail';
  static Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer YOUR_SENDGRID_API_KEY',
  };
  static ApproveEmailCall approveEmailCall = ApproveEmailCall();
  static RejectEmailCall rejectEmailCall = RejectEmailCall();
}

class ApproveEmailCall {
  Future<ApiCallResponse> call({
    String? userEmail = '',
  }) async {
    final baseUrl = SendEmailGroup.getBaseUrl(
      userEmail: userEmail,
    );

    final ffApiRequestBody = '''
{
  "personalizations": [
    {
      "to": [
        {
          "email": "${escapeStringForJson(userEmail)}"
        }
      ],
      "subject": "🎉 تم قبول طلبك"
    }
  ],
  "from": {
    "email": "motnafsteam@gmail.com",
    "name": "فريق مُتَنفس"
  },
  "content": [
    {
      "type": "text/plain",
      "value": "مرحباً،\\n\\nيسعدنا إبلاغك بأنه تم قبول طلبك.\\nيمكنك الآن تسجيل الدخول وبدء إضافة ورش العمل الخاصة بك.\\n\\nنتمنى لك تجربة رائعة معنا.\\n\\nفريق مُتَنفس"
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ApproveEmail',
      apiUrl: '${baseUrl}/send',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer YOUR_SENDGRID_API_KEY',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RejectEmailCall {
  Future<ApiCallResponse> call({
    String? userEmail = '',
  }) async {
    final baseUrl = SendEmailGroup.getBaseUrl(
      userEmail: userEmail,
    );

    final ffApiRequestBody = '''
{
  "personalizations": [
    {
      "to": [
        {
          "email": "${escapeStringForJson(userEmail)}"
        }
      ],
      "subject": "تعذر قبول طلب التسجيل في مُتَنفس"
    }
  ],
  "from": {
    "email": "motnafsteam@gmail.com",
    "name": "فريق مُتَنفس"
  },
  "content": [
    {
      "type": "text/plain",
      "value": "مرحباً،\\n\\nنشكر اهتمامك بالتسجيل في مُتَنفس.\\n\\nنأسف لإبلاغك بأنه تعذر قبول طلب التسجيل في الوقت الحالي. يرجى مراجعة معلومات الوثيقة الخاصة بك والتأكد من صحتها، ثم إعادة التسجيل مرة أخرى.\\n\\nفي حال احتجت أي مساعدة يمكنك التواصل مع ايميل الفريق .\\n\\nمع تمنياتنا لك بالتوفيق.\\n\\nفريق مُتَنفس"
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RejectEmail',
      apiUrl: '${baseUrl}/send',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer YOUR_SENDGRID_API_KEY',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End SendEmail Group Code

class RecommendWorkshopsCall {
  static Future<ApiCallResponse> call({
    String? userId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "userId": "${escapeStringForJson(userId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RecommendWorkshops',
      apiUrl: 'https://ghadaqa.app.n8n.cloud/webhook/recommend-workshops',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? woekshopID(dynamic response) => (getJsonField(
        response,
        r'''$.workshop_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class RecommendWorkshopsBuilderShipCall {
  static Future<ApiCallResponse> call({
    String? userId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "user_id": "${escapeStringForJson(userId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RecommendWorkshopsBuilderShip',
      apiUrl: 'https://xfj2fe.buildship.run/mot-bb07fab9051a',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? workshopID(dynamic response) => (getJsonField(
        response,
        r'''$.workshop_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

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
  if (item is DocumentReference) {
    return item.path;
  }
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

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
