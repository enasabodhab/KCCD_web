import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void showAddBooksDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        insetPadding: EdgeInsets.all(20),
        child: AddBooksDialogContent(),
      );
    },
  );
}

class AddBooksDialogContent extends StatefulWidget {
  @override
  _AddBooksDialogContentState createState() => _AddBooksDialogContentState();
}

class _AddBooksDialogContentState extends State<AddBooksDialogContent> {
  final List<Book> _books = [Book.empty()];
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height * 0.8,
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          // Header with title and close button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'إضافة كتب جديدة',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          Divider(),

          Expanded(
            child: ListView.builder(
              itemCount: _books.length,
              itemBuilder: (context, index) {
                return _buildBookForm(index);
              },
            ),
          ),

          // أزرار الإضافة والحفظ
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                icon: Icon(Icons.add),
                label: Text('إضافة كتاب آخر'),
                onPressed: () {
                  setState(() {
                    _books.add(Book.empty());
                  });
                },
              ),
              ElevatedButton.icon(
                icon: Icon(Icons.save),
                label: Text('حفظ الكتب'),
                onPressed: _submitBooks,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBookForm(int index) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('الكتاب ${index + 1}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),

            // حقل عنوان الكتاب
            TextFormField(
              decoration: InputDecoration(
                labelText: 'عنوان الكتاب',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              onChanged: (value) => _books[index].title = value,
            ),
            SizedBox(height: 8),

            // حقل الوصف
            TextFormField(
              decoration: InputDecoration(
                labelText: 'الوصف',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              maxLines: 2,
              onChanged: (value) => _books[index].description = value,
            ),
            SizedBox(height: 8),

            // حقل المؤلف وعدد الصفحات في صف واحد
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: 'المؤلف',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    onChanged: (value) => _books[index].author = value,
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: 'عدد الصفحات',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (value) => _books[index].pageCount = int.tryParse(value) ?? 0,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),

            // حالة الكتاب الفيزيائية
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: 'الحالة الفيزيائية',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              value: _books[index].physicalState,
              items: ['جيدة', 'متوسطة', 'سيئة']
                  .map((state) => DropdownMenuItem(
                value: state,
                child: Text(state),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _books[index].physicalState = value!;
                });
              },
            ),
            SizedBox(height: 8),

            // اختيار صورة الغلاف
            Row(
              children: [
                ElevatedButton(
                  onPressed: () => _pickImage(index),
                  child: Text('اختر صورة الغلاف', style: TextStyle(fontSize: 12)),
                  style: ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4)),
                ),
                SizedBox(width: 8),
                if (_books[index].coverPhoto != null)
                  Text('تم الاختيار', style: TextStyle(fontSize: 12))
                else
                  Text('لم يتم الاختيار', style: TextStyle(fontSize: 12)),
              ],
            ),

            // زر إزالة الكتاب (إذا كان هناك أكثر من كتاب)
            if (_books.length > 1)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      _books.removeAt(index);
                    });
                  },
                  child: Text('إزالة', style: TextStyle(color: Colors.red, fontSize: 12)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(int index) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _books[index].coverPhoto = File(image.path);
      });
    }
  }

  Future<void> _submitBooks() async {
    // التحقق من صحة البيانات
    for (int i = 0; i < _books.length; i++) {
      final book = _books[i];
      if (book.title.isEmpty || book.author.isEmpty || book.pageCount == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('يرجى ملء جميع الحقول للكتاب ${i + 1}')),
        );
        return;
      }
    }

    try {
      // إنشاء FormData للإرسال
      final formData = FormData();

      // إضافة كل كتاب إلى FormData
      for (int i = 0; i < _books.length; i++) {
        final book = _books[i];

        formData.fields.add(MapEntry('books[$i][Title]', book.title));
        formData.fields.add(MapEntry('books[$i][Author]', book.author));
        formData.fields.add(MapEntry('books[$i][Description]', book.description));
        formData.fields.add(MapEntry('books[$i][PageCount]', book.pageCount.toString()));
        formData.fields.add(MapEntry('books[$i][PhysicalState]', book.physicalState));

        if (book.coverPhoto != null) {
          formData.files.add(MapEntry(
            'books[$i][CoverPhoto]',
            await MultipartFile.fromFile(book.coverPhoto!.path),
          ));
        }
      }

      // إرسال البيانات إلى API
      final response = await Dio().post(
        'http://127.0.0.1:8000/api/books/1',
        data: formData,
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('تم إضافة الكتب بنجاح')),
        );
        Navigator.of(context).pop();
      }
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('حدث خطأ أثناء الإضافة: $error')),
      );
    }
  }
}

class Book {
  String title;
  String author;
  String description;
  int pageCount;
  String physicalState;
  File? coverPhoto;

  Book({
    required this.title,
    required this.author,
    required this.description,
    required this.pageCount,
    required this.physicalState,
    this.coverPhoto,
  });

  // Constructor فارغ
  Book.empty()
      : title = '',
        author = '',
        description = '',
        pageCount = 0,
        physicalState = 'جيدة',
        coverPhoto = null;
}