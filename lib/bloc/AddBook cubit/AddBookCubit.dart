// import 'dart:io';
// import 'package:dio/dio.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';
// import 'package:kccd_web/shared/network/end_point.dart';
// import '../../Save_thing.dart';
// import '../../models/AddBookModel.dart';
// import 'AddBookState.dart';
//
// class AddBookCubit extends Cubit<AddBookState> {
//   AddBookCubit() : super(AddBookInitialState());
//
//   static AddBookCubit get(context) => BlocProvider.of(context);
//
//   AddBookModel? addBookModel;
//
//   /// 📌 إضافة كتاب واحد فقط (اختصار)
//   Future<void> addBook({
//     required int sectionId,
//     required String title,
//     required String author,
//     required String description,
//     required String pageCount,
//     required String physicalState,
//     required File coverPhoto,
//   }) async {
//     await addBooks(
//       sectionId: sectionId,
//       books: [
//         {
//           "Title": title,
//           "Author": author,
//           "Description": description,
//           "PageCount": pageCount,
//           "PhysicalState": physicalState,
//           "CoverPhoto": coverPhoto,
//         },
//       ],
//     );
//   }
//
//   /// 📌 إضافة عدة كتب دفعة واحدة
//   Future<void> addBooks({
//     required int sectionId,
//     required List<Map<String, dynamic>> books,
//   }) async {
//     emit(AddBookLoadingState());
//
//     try {
//       FormData formData = FormData();
//
//       for (int i = 0; i < books.length; i++) {
//         final book = books[i];
//         formData.fields.add(MapEntry("books[$i][Title]", book["Title"]));
//         formData.fields.add(MapEntry("books[$i][Author]", book["Author"]));
//         formData.fields.add(MapEntry("books[$i][Description]", book["Description"]));
//         formData.fields.add(MapEntry("books[$i][PageCount]", book["PageCount"]));
//         formData.fields.add(MapEntry("books[$i][Status]", "متاح"));
//         formData.fields.add(MapEntry("books[$i][PhysicalState]", book["PhysicalState"]));
//
//         if (book["CoverPhoto"] is File) {
//           formData.files.add(
//             MapEntry(
//               "books[$i][CoverPhoto]",
//               await MultipartFile.fromFile(
//                 (book["CoverPhoto"] as File).path,
//                 filename: (book["CoverPhoto"] as File).path.split('/').last,
//               ),
//             ),
//           );
//         }
//       }
//
//       var response = await DioHelper.postData(
//         url: "books/$sectionId",
//         data: formData,
//         token: saveThing.token,
//       );
//
//       if (response.data['status'] == true) {
//         addBookModel = AddBookModel.fromJson(response.data);
//         emit(AddBookSuccessState(addBookModel!));
//       } else {
//         String errorMessage = response.data['message'] ?? 'فشل إضافة الكتاب';
//         if (response.data['errors'] != null) {
//           errorMessage += '\nالأخطاء: ${response.data['errors'].join('\n')}';
//         }
//         emit(AddBookErrorState(errorMessage));
//       }
//     } on DioError catch (error) {
//       String errorMessage = 'حدث خطأ أثناء إضافة الكتاب';
//       if (error.response != null) {
//         errorMessage = _handleDioError(error);
//       }
//       emit(AddBookErrorState(errorMessage));
//     } catch (error) {
//       emit(AddBookErrorState('حدث خطأ غير متوقع: $error'));
//     }
//   }
//
//   String _handleDioError(DioError error) {
//     if (error.response?.data != null && error.response!.data is Map) {
//       final data = error.response!.data as Map;
//       if (data['message'] != null) {
//         return data['message'];
//       }
//       if (error.response?.statusCode == 422 && data['errors'] != null) {
//         return data['errors'].values.map((v) => v.join(', ')).join('\n');
//       }
//     }
//     return 'تعذر الاتصال بالسيرفر: ${error.message}';
//   }
// }
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/Save_thing.dart';
import 'package:kccd_web/shared/network/end_point.dart';
import 'package:kccd_web/shared/network/local/Dio_Helper/Dio_Healper.dart';

import '../../models/AddBookModel.dart';
import '../../screens/Super Admin/ProgramDetailsScreen.dart';
import 'AddBookState.dart';

// class AddBookCubit extends Cubit<AddBookState>{
//
//
//   AddBookCubit() : super(AddBookInitialState());
//   static AddBookCubit get(context)=> BlocProvider.of(context);
//   AddBookModel? addBookModel;
//
//   void addBook(){
//     emit(AddBookLodingState());
//     final data = {
//
//     };
//
//     print("Data to be sent:");
//     print(jsonEncode(data));
//     print("Data to be sent:");
//     print(jsonEncode(data));
//
//     DioHelper.postData(
//       url: AddBook+'/${saveThing.sectionId}',
//       data: data,
//       token: saveThing.token,
//     ).then((value){
//       print("response: ${value.data}");
//
//
//       addBookModel= AddBookModel.fromJson(value.data);
//       print(addBookModel!.message);
//
//       emit(AddBookSuccessState(addBookModel!));
//     })
//         .catchError((error){
//       String errorMessage = 'حدث خطأ غير متوقع';
//
//       if (error is DioError) {
//         final response = error.response;
//
//         if (response != null && response.data is Map) {
//           final data = response.data as Map;
//
//           if (data['message'] != null) {
//             errorMessage = data['message'];
//           } else if (data['error'] != null) {
//             errorMessage = data['error'];
//           } else if (data['errors'] != null && data['errors']['email'] != null) {
//             errorMessage = data['errors']['email'][0];
//           }
//         } else {
//           errorMessage = 'الرد من السيرفر غير مفهوم';
//         }
//       } else {
//         errorMessage = "الرد من السيرفر غير مفهوم...!";
//       }
//
//
//       print(error.toString());
//       print(error.toString());
//       print(error.toString());
//       print(" Error: ${error.toString()}");
//       print(error.toString());
//
//       emit(AddBookErrorState(errorMessage));
//     });
//
//   }
//
// }

class AddBookCubit extends Cubit<AddBookState> {
  AddBookCubit() : super(AddBookInitialState());
  static AddBookCubit get(context) => BlocProvider.of(context);
  AddBookModel? addBookModel;

  Future<void> addBooks(List<Map<String, dynamic>> books) async {
    emit(AddBookLoadingState());

    try {
      FormData formData = FormData.fromMap({});

      // إضافة الكتب إلى FormData
      for (int i = 0; i < books.length; i++) {
        final book = books[i];

        formData.fields.add(MapEntry('books[$i][Title]', book['title'] ?? ''));
        formData.fields.add(MapEntry('books[$i][Author]', book['author'] ?? ''));
        formData.fields.add(MapEntry('books[$i][Description]', book['description'] ?? ''));
        formData.fields.add(MapEntry('books[$i][PageCount]', book['pages']?.toString() ?? '0'));
        formData.fields.add(MapEntry('books[$i][PhysicalState]', book['condition'] ?? 'جيدة'));

        // إضافة الصورة إذا موجودة
        if (book['image_bytes'] != null && book['image_bytes'] is Uint8List) {
          formData.files.add(MapEntry(
            'books[$i][CoverPhoto]',
            MultipartFile.fromBytes(
              book['image_bytes'],
              filename: 'book_$i.jpg',
            ),
          ));
        } else if (book['image_path'] != null) {
          formData.files.add(MapEntry(
            'books[$i][CoverPhoto]',
            await MultipartFile.fromFile(
              book['image_path'],
              filename: 'book_$i.jpg',
            ),
          ));
        }
      }

      final response = await DioHelper.postData(
        url: AddBook+'/${saveThing.sectionId}',
        data: formData,
        token: saveThing.token,
      );

      addBookModel = AddBookModel.fromJson(response.data);
      emit(AddBookSuccessState(addBookModel!));

    } catch (error) {
      String errorMessage = 'حدث خطأ غير متوقع';

      if (error is DioError) {
        final response = error.response;
        if (response != null && response.data is Map) {
          final data = response.data as Map;
          errorMessage = data['message']?.toString() ??
              data['error']?.toString() ??
              'حدث خطأ في الخادم';
        } else {
          errorMessage = error.message ?? 'لا يمكن الاتصال بالخادم';
        }
      }

      emit(AddBookErrorState(errorMessage));
    }
  }
}