import 'dart:convert';

import 'package:dio/dio.dart';

import '../../end_point.dart';

class DioHelper {
  static Dio? dio;
  static init() {
    dio = Dio(BaseOptions(
      baseUrl: BaseUrl ,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 50),
      receiveTimeout: const Duration(seconds: 30),
    ));
  }

  static Future<Response> getData(
      {
        required String url,
        Map<String, dynamic>? qury,
        String lang = 'en',
        dynamic token})
  async {
    dio!.options.headers = {
      'Content-Type': 'application/json',
      'lang': lang,
      'Authorization': 'Bearer ${token}'
    };
    return await dio!.get(url, queryParameters: qury);
  }

  static Future<Response> postData(
      {required String url,
        Map<String, dynamic>? qury,
        // Map<String, dynamic>? data,
        dynamic data, // Change type to dynamic to support FormData
        dynamic token,
        String lang = 'en'}) async {
    dio!.options.headers = {
      'Authorization': ' Bearer ${token}',
      // 'Content-Type': 'application/json',
      'Content-Type': data is FormData ? 'multipart/form-data' : 'application/json',

      'lang': lang,

    };
    return await dio!.post(
      url,
      queryParameters: qury,
      data: data,
    );
  }
  // static Future<Response> postData({
  //   required String url,
  //   Map<String, dynamic>? qury,
  //   dynamic data, // تدعم FormData أو Map
  //   dynamic token,
  //   String lang = 'en',
  // }) async {
  //   dio!.options.headers = {
  //     'Authorization': 'Bearer $token',
  //     'Content-Type': data is FormData ? 'multipart/form-data' : 'application/json',
  //     'lang': lang,
  //   };
  //
  //   return await dio!.post(
  //     url,
  //     queryParameters: qury,
  //     data: data is FormData ? data : jsonEncode(data),
  //   );
  // }


  static Future<Response> putData(
      {required String url,
        Map<String, dynamic>? qury,
        required Map<String, dynamic> data,
        dynamic token,

        String lang = 'en'}) async {
    dio!.options.headers = {
      'Content-Type': 'application/json',
      'lang': lang,
      'Authorization': ' Bearer ${token}'
    };
    return await dio!.put(
      url,
      queryParameters: qury,
      data: data,
    );
  }

  static Future<Response> deleteData(
      {
        required String url,
        Map<String, dynamic>? qury,
        String lang = 'en',
        dynamic token})
  async {
    dio!.options.headers = {
      'Content-Type': 'application/json',
      'lang': lang,
      'Authorization': 'Bearer ${token}'
    };
    return await dio!.delete(
      url,
      queryParameters: qury,

    );
  }
  // في ملف Dio_Healper.dart

  static Future<Response> patchData({
    required String url,
    Map<String, dynamic>? qury,
    dynamic data,
    dynamic token,
    String lang = 'en',
  }) async {
    dio!.options.headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': data is FormData ? 'multipart/form-data' : 'application/json',
      'lang': lang,
    };

    return await dio!.patch(
      url,
      queryParameters: qury,
      data: data,
    );
  }
}

