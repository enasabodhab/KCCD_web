import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kccd_web/constant/colors.dart';

import '../../Save_thing.dart';
import '../../bloc/ DeleteBook/DeleteBookCubit.dart';
import '../../bloc/ ShowAllBooks/ShowAllBooksCubit.dart';
import '../../bloc/ ShowAllBooks/ShowAllBooksState.dart';
import '../../bloc/AddBook cubit/AddBookCubit.dart';
import '../../bloc/AddBook cubit/AddBookState.dart';
import '../../bloc/ShowOneBook/ShowOneBookCubit.dart';
import '../../bloc/ShowOneBook/ShowOneBookState.dart';
import '../../bloc/SearchBooks/SearchBooksCubit.dart';
import '../../bloc/SearchBooks/SearchBooksState.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../models/ShowAllBooksModel.dart' as ShowAllBooks;
import '../../shared/network/end_point.dart';
import 'package:image_picker/image_picker.dart';



class SectionBooksScreen extends StatefulWidget {
  final String sectionTitle;
  final int sectionId;

  const SectionBooksScreen({
    super.key,
    required this.sectionTitle,
    required this.sectionId,
  });

  @override
  State<SectionBooksScreen> createState() => _SectionBooksScreenState();
}

class _SectionBooksScreenState extends State<SectionBooksScreen> {
  final TextEditingController searchController = TextEditingController();
  String filterStatus = 'الكل';
  final List<String> filterOptions = ['الكل', 'متاح', 'محجوز'];
  String searchQuery = '';
  late ShowAllBooksCubit _cubit;
  late DeleteBookCubit _deleteBookCubit;
  late SearchBooksCubit _searchBooksCubit;

  final ImagePicker _imagePicker = ImagePicker();


  File? image;
  Uint8List? _imageBytes; // أضف هذا للملفات على الويب
  final ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      if (pickedFile != null) {
        if (kIsWeb) {
          // للويب: تحويل الملف إلى bytes
          pickedFile.readAsBytes().then((bytes) {
            setState(() {
              _imageBytes = bytes;
            });
          });
        } else {
          // للجوال: استخدام File مباشرة
          image = File(pickedFile.path);
        }
      }
    });
  }
  @override
  void initState() {
    super.initState();
    _cubit = ShowAllBooksCubit();
    _deleteBookCubit = DeleteBookCubit();
    _searchBooksCubit = SearchBooksCubit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _cubit.getAllBooks(widget.sectionId);
    });
  }

  @override
  void dispose() {
    _cubit.close();
    _deleteBookCubit.close();
    _searchBooksCubit.close();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sectionId = widget.sectionId; // هنا يمكنك استخراجه مرة واحدة

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => _cubit),
        BlocProvider(create: (_) => _deleteBookCubit),
        BlocProvider(create: (_) => _searchBooksCubit),
      ],
      child: BlocConsumer<ShowAllBooksCubit, ShowAllBooksState>(
        listener: (context, state) {
          if (state is ShowAllBooksErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<ShowAllBooksCubit>();
          List<ShowAllBooks.BookData>? books = cubit.showAllBooksModel?.books;
          final filteredBooks = _filterAndSearchBooks(books);

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              appBar: AppBar(
                title: Text("كتب قسم ${widget.sectionTitle}",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                backgroundColor: ConstColors.darkBlue,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.refresh),
                    onPressed: () => cubit.getAllBooks(widget.sectionId),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed:
                        () {
                          _showAddBookDialog();
                          saveThing.sectionId=sectionId;

                        },
                    tooltip: 'إضافة كتاب جديد',
                  ),
                ],
              ),
              body: Column(
                children: [
                  _buildSearchAndFilterRow(),
                  Expanded(
                    child: _buildBooksContent(state, filteredBooks),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  List<ShowAllBooks.BookData> _filterAndSearchBooks(List<ShowAllBooks.BookData>? books) {
    if (books == null) return [];
    return books.where((book) {
      final matchesStatus = filterStatus == 'الكل' || book.status == filterStatus;
      final matchesSearch = searchQuery.isEmpty ||
          (book.title?.contains(searchQuery) ?? false) ||
          (book.author?.contains(searchQuery) ?? false);
      return matchesStatus && matchesSearch;
    }).toList();
  }

  Widget _buildSearchAndFilterRow() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'ابحث عن كتاب...',
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
                if (value.isNotEmpty) {
                  _searchBooksCubit.searchBooks(value);
                } else {
                  _cubit.getAllBooks(widget.sectionId);
                }
              },
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: DropdownButton<String>(
              value: filterStatus,
              icon: const Icon(Icons.filter_alt, color: ConstColors.orange),
              underline: Container(),
              items: filterOptions
                  .map((value) => DropdownMenuItem(value: value, child: Text(value)))
                  .toList(),
              onChanged: (newValue) => setState(() => filterStatus = newValue!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBooksContent(ShowAllBooksState state, List<ShowAllBooks.BookData> books) {
    if (state is ShowAllBooksLoadingState) {
      return const Center(child: CircularProgressIndicator(color: ConstColors.orange));
    }
    if (state is ShowAllBooksErrorState && books.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 50, color: Colors.red),
            const SizedBox(height: 16),
            Text(state.error),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _cubit.getAllBooks(widget.sectionId),
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      );
    }
    if (books.isEmpty) {
      return const Center(child: Text('لا توجد كتب متاحة', style: TextStyle(fontSize: 18, color: Colors.grey)));
    }

    return BlocConsumer<SearchBooksCubit, SearchBooksState>(
      listener: (context, searchState) {
        if (searchState is SearchBooksErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(searchState.error)));
        }
      },
      builder: (context, searchState) {
        final booksToShow = searchState is SearchBooksSuccessState
            ? searchState.searchBooksModel.books
            .map((b) => ShowAllBooks.BookData.fromJson(b as Map<String, dynamic>))
            .toList()
            : books;

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.6,
          ),
          itemCount: booksToShow.length,
          itemBuilder: (context, index) => buildBookCard(booksToShow[index]),
        );
      },
    );
  }

  Widget buildBookCard(ShowAllBooks.BookData book) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _showBookDetails(book),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 300,
              width: double.infinity,
              child:    ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child:Image.network(
                  ImageBaseUrl+book.coverPhoto,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  loadingBuilder: (context, child, progress) => progress == null ? child : _buildLoadingIndicator(),
                  errorBuilder: (_, __, ___) => _buildPlaceholderImage(),
                ),
                // _buildBookImage(book.coverPhoto),
              ),
              // ClipRRect(
              //   borderRadius: BorderRadius.circular(12),
              //   child: (book.coverPhoto != null)
              //       ? Image.network(
              //     ImageBaseUrl+book.coverPhoto,
              //     width: 140,
              //     height: 140,
              //     fit: BoxFit.cover,
              //     errorBuilder: (context, error, stackTrace) {
              //       // في حال الرابط موجود بس ما قدر يحمل الصورة (رابط غلط مثلًا)
              //       return Image.asset(
              //         'assets/images/freeProfail.jpg',
              //         width: 140,
              //         height: 140,
              //         fit: BoxFit.cover,
              //       );
              //     },
              //   )
              //       : Image.asset(
              //     // في حال الرابط أصلاً null أو فاضي
              //     'assets/images/freeProfail.jpg',
              //     width: 140,
              //     height: 140,
              //     fit: BoxFit.cover,
              //   ),
              // ),


            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(book.title ?? 'بدون عنوان',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Text(book.author ?? 'مؤلف غير معروف',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: book.status == 'متاح' ? Colors.green.withOpacity(0.2) : Colors.orange.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(book.status ?? 'غير معروف',
                            style: TextStyle(
                                fontSize: 12,
                                color: book.status == 'متاح' ? Colors.green : Colors.orange,
                                fontWeight: FontWeight.bold)),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.info_outline, size: 20),
                        onPressed: () => _showBookDetails(book),
                        color: ConstColors.orange,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookImage(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) return _buildPlaceholderImage();
    final fullUrl = imageUrl.startsWith('http') ? imageUrl : '$BaseUrl/$imageUrl';
    return Image.network(
      fullUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, progress) => progress == null ? child : _buildLoadingIndicator(),
      errorBuilder: (_, __, ___) => _buildPlaceholderImage(),
    );
  }

  Widget _buildLoadingIndicator() => const Center(child: CircularProgressIndicator(color: ConstColors.orange));

  void _showBookDetails(ShowAllBooks.BookData book) {
    saveThing.bookId = book.id ?? 0;

    showCustomDialog(
      context: context,
      title: 'تفاصيل الكتاب',
      customWidth: 500,
      customHeight: 700,
      primaryButtonText: 'حذف',
      primaryButtonIcon: Icons.delete,
      primaryButtonAction: () {
        if (book.id != null) {
          showCustomDialog(
            context: context,
            customWidth: 300,
            customHeight: 180,
            title: 'تأكيد الحذف',
            contentBuilder: (_) => [
              const Text("هل أنت متأكد من حذف هذا الكتاب؟", style: TextStyle(fontSize: 16)),
            ],
            primaryButtonText: 'تأكيد',
            primaryButtonIcon: Icons.check,
            primaryButtonAction: ()  {
              // تنفيذ الحذف
               _deleteBookCubit.deleteBook();

              // إغلاق نافذة التأكيد
              Navigator.of(context).pop();

              // إغلاق نافذة تفاصيل الكتاب
              Navigator.of(context).pop();

              // إشعار نجاح الحذف
              showTopLeftSnackbar(context, 'تم حذف الكتاب بنجاح');

              // تحديث قائمة الكتب
              _cubit.getAllBooks(widget.sectionId);
            },
            secondaryButtonText: 'إلغاء',
            secondaryButtonIcon: Icons.cancel,
            secondaryButtonAction: () => Navigator.of(context).pop(),
          );
        }
      },
      contentBuilder: (_) => [
        BlocProvider(
          create: (_) => ShowOneBookCubit()..getBookDetails(),
          child: BlocConsumer<ShowOneBookCubit, ShowOneBookState>(
            listener: (context, state) {
              if (state is ShowOneBookErrorState) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error)));
              }
            },
            builder: (context, state) {
              if (state is ShowOneBookLoadingState) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is ShowOneBookSuccessState) {
                final details = state.bookModel.book;
                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (details?.coverPhoto != null && details!.coverPhoto!.isNotEmpty)
                          Center(
                            child:
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child:Image.network(
                                ImageBaseUrl+book.coverPhoto,
                                fit: BoxFit.cover,
                                width: 300,
                                height: 300,
                                loadingBuilder: (context, child, progress) => progress == null ? child : _buildLoadingIndicator(),
                                errorBuilder: (_, __, ___) => _buildPlaceholderImage(),
                              ),
                              // _buildBookImage(book.coverPhoto),
                            ),
                            // ClipRRect(
                            //   borderRadius: BorderRadius.circular(12),
                            //   child: Image.network(
                            //     details.coverPhoto!.startsWith('http')
                            //         ? details.coverPhoto!
                            //         : '$BaseUrl/${details.coverPhoto!}',
                            //     width: 200,
                            //     height: 300,
                            //     fit: BoxFit.cover,
                            //     loadingBuilder: (context, child, progress) =>
                            //     progress == null ? child : const CircularProgressIndicator(),
                            //     errorBuilder: (_, __, ___) => _buildPlaceholderImage(),
                            //   ),
                            // ),
                          )
                        else
                          _buildPlaceholderImage(),
                        const SizedBox(height: 16),
                        _buildDetailRow('اسم الكتاب:', details?.title ?? 'غير معروف'),
                        _buildDetailRow('الوصف:', details?.description ?? 'لا يوجد وصف'),
                        _buildDetailRow('المؤلف:', details?.author ?? 'غير معروف'),
                        _buildDetailRow('عدد الصفحات:', details?.pageCount?.toString() ?? 'غير معروف'),
                        _buildDetailRow('حالة الحجز:', details?.status ?? 'غير معروف',
                            color: details?.status == 'متاح' ? Colors.green : Colors.orange),
                        _buildDetailRow('الحالة الفيزيائية:', details?.physicalState ?? 'غير معروف',
                            color: details?.physicalState == 'جيدة' ? Colors.blue : Colors.red),
                        if (details?.sections != null && details!.sections.isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 10),
                              const Text('الأقسام المتاحة:', style: TextStyle(fontWeight: FontWeight.bold)),
                              ...details.sections.map((s) => Text('- ${s.sectionName}')),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ],
      secondaryButtonText: 'إغلاق',
      secondaryButtonIcon: Icons.close,
      secondaryButtonAction: () => Navigator.pop(context),
    );
  }

  Widget _buildPlaceholderImage() => Container(
    color: Colors.grey[200],
    height: 300,
    width: double.infinity,
    child: Center(child: Icon(Icons.menu_book_rounded, size: 60, color: Colors.grey[400])),
  );

  Widget _buildDetailRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
              width: 120,
              child: Text(label,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: ConstColors.darkBlue))),
          const SizedBox(width: 8),
          Expanded(child: Text(value, style: TextStyle(color: color ?? Colors.black, fontSize: 16))),
        ],
      ),
    );
  }

  // دالة لعرض Snackbar في أعلى اليسار
  // void showTopLeftSnackbar(BuildContext context, String message) {
  //   final overlay = Overlay.of(context);
  //   final overlayEntry = OverlayEntry(
  //     builder: (context) => Positioned(
  //       top: 50,
  //       left: 20,
  //       child: Material(
  //         color: Colors.transparent,
  //         child: Container(
  //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  //           decoration: BoxDecoration(
  //             color: Colors.green,
  //             borderRadius: BorderRadius.circular(8),
  //             boxShadow: [
  //               BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2)),
  //             ],
  //           ),
  //           child: Text(message,
  //               style: GoogleFonts.cairo(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold)),
  //         ),
  //       ),
  //     ),
  //   );
  //
  //   overlay?.insert(overlayEntry);
  //   Future.delayed(const Duration(seconds: 3), () => overlayEntry.remove());
  // }

  // void _showAddBookDialog() {
  //   final List<Map<String, dynamic>> newBooks = [];
  //   final titleController = TextEditingController();
  //   final descController = TextEditingController();
  //   final authorController = TextEditingController();
  //   final pagesController = TextEditingController();
  //   String? selectedImagePath;
  //   String reservationStatus = 'متاح';
  //   String bookCondition = 'جيدة';
  //
  //   showCustomDialog(
  //     context: context,
  //     title: 'إضافة كتاب جديد',
  //     customWidth: 550,
  //     customHeight: 750,
  //     contentBuilder: (setStateDialog) {
  //       Future<void> _pickImage() async {
  //         try {
  //           final XFile? image = await _imagePicker.pickImage(source: ImageSource.gallery);
  //           if (image != null) {
  //             selectedImagePath = image.path;
  //             setStateDialog(() {});
  //           }
  //         } catch (e) {
  //           print("خطأ في اختيار الصورة: $e");
  //         }
  //       }
  //
  //       void addCurrentBook() {
  //         if (titleController.text.trim().isEmpty || selectedImagePath == null) return;
  //
  //         newBooks.add({
  //           'title': titleController.text.trim(),
  //           'description': descController.text.trim(),
  //           'author': authorController.text.trim(),
  //           'pages': pagesController.text.trim(),
  //           'reservation': reservationStatus,
  //           'condition': bookCondition,
  //           'image': selectedImagePath!,
  //         });
  //
  //         titleController.clear();
  //         descController.clear();
  //         authorController.clear();
  //         pagesController.clear();
  //         selectedImagePath = null;
  //         setStateDialog(() {});
  //       }
  //
  //       return [
  //         _buildImagePickerCard(),
  //         const SizedBox(height: 20),
  //         _buildBookInfoFields(titleController, descController, authorController, pagesController),
  //         const SizedBox(height: 20),
  //         _buildConditionDropdowns(
  //           reservationStatus,
  //           bookCondition,
  //               (val) {
  //             reservationStatus = val;
  //             setStateDialog(() {});
  //           },
  //               (val) {
  //             bookCondition = val;
  //             setStateDialog(() {});
  //           },
  //         ),
  //
  //       ];
  //     },
  //     primaryButtonText: 'حفظ الكتب',
  //     primaryButtonIcon: Icons.save,
  //     primaryButtonAction: () {
  //
  //     },
  //     secondaryButtonText: 'إلغاء',
  //     secondaryButtonIcon: Icons.close,
  //     secondaryButtonAction: () => Navigator.pop(context),
  //   );
  // }
  // Widget _buildImagePickerCard(
  //     ) {
  //   return Card(
  //     elevation: 2,
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(12),
  //       side: BorderSide(color: Colors.grey.shade200),
  //     ),
  //     child: Padding(
  //       padding: const EdgeInsets.all(12),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Row(
  //             children: const [
  //               Icon(Icons.image, color: ConstColors.darkBlue),
  //               SizedBox(width: 8),
  //               Text('غلاف الكتاب', style: TextStyle(fontWeight: FontWeight.bold)),
  //             ],
  //           ),
  //           const SizedBox(height: 12),
  //           if (image != null)
  //             Container(
  //               height: 200, // ارتفاع ثابت
  //               width: double.infinity,
  //               decoration: BoxDecoration(
  //                 borderRadius: BorderRadius.circular(8),
  //                 border: Border.all(color: Colors.grey.shade300),
  //               ),
  //               child: ClipRRect(
  //                 borderRadius: BorderRadius.circular(6),
  //                 child: FittedBox(
  //                   fit: BoxFit.contain, // سيظهر الصورة كاملة مع الحفاظ على النسب
  //                   child: Image.file(image!),
  //                 ),
  //               ),
  //             ),
  //           const SizedBox(height: 12),
  //           SizedBox(
  //             width: double.infinity,
  //             child: ElevatedButton.icon(
  //               icon: const Icon(Icons.upload),
  //               label: const Text('اختر صورة الغلاف'),
  //               onPressed: pickImage,
  //               style: ElevatedButton.styleFrom(
  //                 backgroundColor: ConstColors.orange,
  //                 foregroundColor: Colors.white,
  //                 padding: const EdgeInsets.symmetric(vertical: 14),
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
  Widget _buildImagePickerCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.image, color: ConstColors.darkBlue),
                SizedBox(width: 8),
                Text('غلاف الكتاب', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),

            // عرض الصورة - هذا هو الجزء المعدل
            if (image != null || _imageBytes != null)
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: kIsWeb
                      ? _imageBytes != null
                      ? Image.memory(
                    _imageBytes!,
                    fit: BoxFit.contain,
                  )
                      : const Icon(Icons.error, color: Colors.red)
                      : Image.file(
                    image!,
                    fit: BoxFit.contain,
                  ),
                ),
              )
            else
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const Center(
                  child: Icon(Icons.image, size: 50, color: Colors.grey),
                ),
              ),

            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.upload),
                label: const Text('اختر صورة الغلاف'),
                onPressed: pickImage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ConstColors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
//   void _showAddBookDialog() {
//     final List<Map<String, dynamic>> newBooks = [];
//     final titleController = TextEditingController();
//     final descController = TextEditingController();
//     final authorController = TextEditingController();
//     final pagesController = TextEditingController();
//     String? selectedImagePath;
//     Uint8List? selectedImageBytes; // أضف هذا للويب
//     String reservationStatus = 'متاح';
//     String bookCondition = 'جيدة';
//
//     showCustomDialog(
//       context: context,
//       title: 'إضافة كتاب جديد',
//       customWidth: 550,
//       customHeight: 750,
//       contentBuilder: (setStateDialog) {
//         Future<void> _pickImage() async {
//           try {
//             final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
//             if (image != null) {
//               if (kIsWeb) {
//                 // للويب: حفظ bytes الصورة
//                 final bytes = await image.readAsBytes();
//                 setStateDialog(() {
//                   selectedImageBytes = bytes;
//                 });
//               } else {
//                 // للجوال: حفظ path الصورة
//                 setStateDialog(() {
//                   selectedImagePath = image.path;
//                 });
//               }
//             }
//           } catch (e) {
//             print("خطأ في اختيار الصورة: $e");
//           }
//         }
//
//         void addCurrentBook() {
//           if (titleController.text.trim().isEmpty ||
//               (selectedImagePath == null && selectedImageBytes == null)) return;
//
//           newBooks.add({
//             'title': titleController.text.trim(),
//             'description': descController.text.trim(),
//             'author': authorController.text.trim(),
//             'pages': pagesController.text.trim(),
//             'reservation': reservationStatus,
//             'condition': bookCondition,
//             'image_path': selectedImagePath,
//             'image_bytes': selectedImageBytes, // أضف هذا للويب
//           });
//
//           titleController.clear();
//           descController.clear();
//           authorController.clear();
//           pagesController.clear();
//           selectedImagePath = null;
//           selectedImageBytes = null;
//           setStateDialog(() {});
//         }
//
//         return [
//           // استبدال _buildImagePickerCard بدالة معدلة
//           _buildDialogImagePickerCard(_pickImage, selectedImagePath, selectedImageBytes, setStateDialog),
//           const SizedBox(height: 20),
//           _buildBookInfoFields(titleController, descController, authorController, pagesController),
//           const SizedBox(height: 20),
//           _buildConditionDropdowns(
//             reservationStatus,
//             bookCondition,
//                 (val) {
//               reservationStatus = val;
//               setStateDialog(() {});
//             },
//                 (val) {
//               bookCondition = val;
//               setStateDialog(() {});
//             },
//           ),
//           SizedBox(
//             height: 30,
//           ),
//           // داخل الديالوج
//           ElevatedButton(
//             onPressed: () {
//               addCurrentBook(); // الدالة اللي بتنضف الحقول وتحفظ الكتاب الحالي
//               setStateDialog(() {}); // تحديث الواجهة
//             },
//             child: Text('إضافة كتاب آخر'),
//           ),
//
// // وفي الأخير تعرضي عدد الكتب المضافة
//           Text('تم إضافة ${newBooks.length} كتاب/كتب'),
//         ];
//       },
//       primaryButtonText: 'حفظ الكتب',
//       primaryButtonIcon: Icons.save,
//       // primaryButtonAction: () {
//       //   // هنا يمكنك إضافة كود الحفظ
//       // },
//       primaryButtonAction: () {
//         // جمع البيانات من الحقول وإضافتها للمصفوفة
//         if (titleController.text.trim().isNotEmpty &&
//             (selectedImagePath != null || selectedImageBytes != null)) {
//
//           final newBook = {
//             'title': titleController.text.trim(),
//             'description': descController.text.trim(),
//             'author': authorController.text.trim(),
//             'pages': pagesController.text.trim(),
//             'condition': bookCondition,
//             'image_path': selectedImagePath,
//             'image_bytes': selectedImageBytes,
//           };
//
//           newBooks.add(newBook);
//         }
//
//         // إرسال المصفوفة عبر الـ Cubit
//         if (newBooks.isNotEmpty) {
//           AddBookCubit.get(context).addBooks(newBooks);
//           Navigator.pop(context);
//         } else {
//           // عرض رسالة أن المستخدم لم يضف أي كتب
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('يرجى إضافة كتاب واحد على الأقل')),
//           );
//         }
//       },
//       secondaryButtonText: 'إلغاء',
//       secondaryButtonIcon: Icons.close,
//       secondaryButtonAction: () => Navigator.pop(context),
//     );
//   }
  void _showAddBookDialog() {
    final List<Map<String, dynamic>> newBooks = [];
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final authorController = TextEditingController();
    final pagesController = TextEditingController();
    String? selectedImagePath;
    Uint8List? selectedImageBytes;
    String reservationStatus = 'متاح';
    String bookCondition = 'جيدة';

    showCustomDialog(
      context: context,
      title: 'إضافة كتاب جديد',
      customWidth: 550,
      customHeight: 750,
      contentBuilder: (setStateDialog) {
        // إضافة BlocConsumer هنا
        return[
        BlocConsumer<AddBookCubit, AddBookState>(
          listener: (context, state) {
            if (state is AddBookSuccessState) {
              _cubit.getAllBooks(widget.sectionId);

              // عند النجاح، إغلاق الديالوج وإظهار رسالة النجاح
              Navigator.of(context).pop();
              showTopLeftSnackbar(context, state.addBookModel.message);
            } else if (state is AddBookErrorState) {
              // عند الخطأ، إظهار رسالة الخطأ
              showTopLeftSnackbar(context, state.error, isError: true);
            }
          },
          builder: (context, state) {
            Future<void> _pickImage() async {
              try {
                final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
                if (image != null) {
                  if (kIsWeb) {
                    final bytes = await image.readAsBytes();
                    setStateDialog(() {
                      selectedImageBytes = bytes;
                    });
                  } else {
                    setStateDialog(() {
                      selectedImagePath = image.path;
                    });
                  }
                }
              } catch (e) {
                print("خطأ في اختيار الصورة: $e");
              }
            }

            void addCurrentBook() {
              if (titleController.text.trim().isEmpty ||
                  (selectedImagePath == null && selectedImageBytes == null)) {
                showTopLeftSnackbar(context, "يرجى ملء جميع الحقول", isError: true);
                return;
              }

              newBooks.add({
                'title': titleController.text.trim(),
                'description': descController.text.trim(),
                'author': authorController.text.trim(),
                'pages': pagesController.text.trim(),
                'reservation': reservationStatus,
                'condition': bookCondition,
                'image_path': selectedImagePath,
                'image_bytes': selectedImageBytes,
              });

              titleController.clear();
              descController.clear();
              authorController.clear();
              pagesController.clear();
              selectedImagePath = null;
              selectedImageBytes = null;
              setStateDialog(() {});
            }

            return Column(
              children: [
                // محتوى الديالوج
                _buildDialogImagePickerCard(_pickImage, selectedImagePath, selectedImageBytes, setStateDialog),
                const SizedBox(height: 20),
                _buildBookInfoFields(titleController, descController, authorController, pagesController),
                const SizedBox(height: 20),
                _buildConditionDropdowns(
                  reservationStatus,
                  bookCondition,
                      (val) {
                    reservationStatus = val;
                    setStateDialog(() {});
                  },
                      (val) {
                    bookCondition = val;
                    setStateDialog(() {});
                  },
                ),
                const SizedBox(height: 20),

                // زر إضافة كتاب آخر
                ElevatedButton(
                  onPressed: addCurrentBook,
                  child: const Text('إضافة كتاب آخر'),
                ),

                // عرض عدد الكتب المضافة
                Text('تم إضافة ${newBooks.length} كتاب/كتب'),

                // مؤشر التحميل
                if (state is AddBookLoadingState)
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(),
                  ),
              ],
            );
          },
        ),
        ];
      },
      primaryButtonText: 'حفظ الكتب',
      primaryButtonIcon: Icons.save,
      primaryButtonAction: () {
        // جمع البيانات من الحقول وإضافتها للمصفوفة
        if (titleController.text.trim().isNotEmpty &&
            (selectedImagePath != null || selectedImageBytes != null)) {
          final newBook = {
            'title': titleController.text.trim(),
            'description': descController.text.trim(),
            'author': authorController.text.trim(),
            'pages': pagesController.text.trim(),
            'condition': bookCondition,
            'image_path': selectedImagePath,
            'image_bytes': selectedImageBytes,
          };
          newBooks.add(newBook);
        }

        // إرسال المصفوفة عبر الـ Cubit
        if (newBooks.isNotEmpty) {
          AddBookCubit.get(context).addBooks(newBooks);
        } else {
          showTopLeftSnackbar(context, 'يرجى إضافة كتاب واحد على الأقل', isError: true);
        }
      },
      secondaryButtonText: 'إلغاء',
      secondaryButtonIcon: Icons.close,
      secondaryButtonAction: () => Navigator.pop(context),
    );
  }
  Widget _buildDialogImagePickerCard(
      Function() onPickImage,
      String? imagePath,
      Uint8List? imageBytes,
      void Function(void Function()) setStateDialog
      ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.image, color: ConstColors.darkBlue),
                SizedBox(width: 8),
                Text('غلاف الكتاب', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),

            // عرض الصورة في الديالوج
            if (imagePath != null || imageBytes != null)
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: kIsWeb
                      ? imageBytes != null
                      ? Image.memory(
                    imageBytes,
                    fit: BoxFit.cover,
                  )
                      : const Icon(Icons.error, color: Colors.red)
                      : Image.file(
                    File(imagePath!),
                    fit: BoxFit.cover,
                  ),
                ),
              )
            else
              Container(
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const Center(
                  child: Icon(Icons.image, size: 40, color: Colors.grey),
                ),
              ),

            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.upload),
                label: const Text('اختر صورة الغلاف'),
                onPressed: onPickImage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ConstColors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildBookInfoFields(
      TextEditingController titleCtrl,
      TextEditingController descCtrl,
      TextEditingController authorCtrl,
      TextEditingController pagesCtrl,
      ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTextField(titleCtrl, 'عنوان الكتاب', Icons.title),
            const SizedBox(height: 16),
            _buildTextField(descCtrl, 'الوصف', Icons.description, maxLines: 3),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildTextField(authorCtrl, 'المؤلف', Icons.person)),
                const SizedBox(width: 16),
                Expanded(child: _buildTextField(pagesCtrl, 'عدد الصفحات', Icons.numbers, isNumber: true)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String label,
      IconData icon, {
        int maxLines = 1,
        bool isNumber = false,
      }) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        prefixIcon: Icon(icon, size: 20),
      ),
    );
  }

  Widget _buildConditionDropdowns(
      String reservation,
      String condition,
      Function(String) onReservationChanged,
      Function(String) onConditionChanged,
      ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const SizedBox(width: 16),
            Expanded(
              child: _buildDropdownField(
                label: 'الحالة الفيزيائية',
                value: condition,
                items: ['جيدة', 'سيئة'],
                onChanged: onConditionChanged,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: Container(),
            items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (val) => onChanged(val!),
          ),
        ),
      ],
    );
  }
//   void _showAddBookDialog() {
//     final List<Map<String, dynamic>> newBooks = [];
//     final titleController = TextEditingController();
//     final descController = TextEditingController();
//     final authorController = TextEditingController();
//     final pagesController = TextEditingController();
//     String? selectedImagePath;
//     String reservationStatus = 'متاح';
//     String bookCondition = 'جيدة';
//
//     showCustomDialog(
//       context: context,
//       title: 'إضافة كتاب جديد',
//       customWidth: 550,
//       customHeight: 750,
//       contentBuilder: (setStateDialog) {
//         Future<void> _pickImage() async {
//           try {
//             final XFile? image = await _imagePicker.pickImage(source: ImageSource.gallery);
//             if (image != null) {
//               selectedImagePath = image.path;
//               setStateDialog(() {});
//             }
//           } catch (e) {
//             print("خطأ في اختيار الصورة: $e");
//           }
//         }
//
//         void addCurrentBook() {
//           if (titleController.text.trim().isEmpty || selectedImagePath == null) return;
//
//           newBooks.add({
//             'title': titleController.text.trim(),
//             'description': descController.text.trim(),
//             'author': authorController.text.trim(),
//             'pages': pagesController.text.trim(),
//             'reservation': reservationStatus,
//             'condition': bookCondition,
//             'image': selectedImagePath!,
//           });
//
//           titleController.clear();
//           descController.clear();
//           authorController.clear();
//           pagesController.clear();
//           selectedImagePath = null;
//           setStateDialog(() {});
//         }
//
//         return [
//           _buildImagePickerCard(_pickImage, selectedImagePath, setStateDialog),
//           const SizedBox(height: 20),
//           _buildBookInfoFields(titleController, descController, authorController, pagesController),
//           const SizedBox(height: 20),
//           _buildConditionDropdowns(
//             reservationStatus,
//             bookCondition,
//                 (val) {
//               reservationStatus = val;
//               setStateDialog(() {});
//             },
//                 (val) {
//               bookCondition = val;
//               setStateDialog(() {});
//             },
//           ),
//           const SizedBox(height: 24),
//           Row(
//             children: [
//               Expanded(
//                 child: ElevatedButton.icon(
//                   icon: const Icon(Icons.add_circle_outline),
//                   label: const Text('إضافة كتاب آخر'),
//                   onPressed: () {
//                     addCurrentBook();
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text('تمت إضافة كتاب (${newBooks.length})'),
//                         duration: const Duration(seconds: 2),
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: ConstColors.darkBlue,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: OutlinedButton.icon(
//                   icon: const Icon(Icons.save),
//                   label: const Text('حفظ الكتب'),
//                   onPressed: () {
//                     // if (titleController.text.trim().isNotEmpty && selectedImagePath != null) {
//                     //   addCurrentBook();
//                     // }
//                     //
//                     // if (newBooks.isNotEmpty) {
//                     //   setState(() {
//                     //     books.addAll(newBooks);
//                     //   });
//                     //   Navigator.of(context).pop();
//                     // } else {
//                     //   ScaffoldMessenger.of(context).showSnackBar(
//                     //     const SnackBar(
//                     //       content: Text('الرجاء إضافة كتاب واحد على الأقل'),
//                     //       duration: Duration(seconds: 2),
//                     //     ),
//                     //   );
//                     // }
//                   },
//                   style: OutlinedButton.styleFrom(
//                     foregroundColor: ConstColors.orange,
//                     side: BorderSide(color: ConstColors.orange),
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           if (newBooks.isNotEmpty)
//             Padding(
//               padding: const EdgeInsets.only(top: 12),
//               child: Text(
//                 'عدد الكتب الجاهزة للحفظ: ${newBooks.length}',
//                 style: TextStyle(
//                   color: Colors.grey.shade600,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//         ];
//       },
//       primaryButtonText: 'حفظ الكتب',
//       primaryButtonIcon: Icons.save,
//       primaryButtonAction: () {
//         // if (titleController.text.trim().isNotEmpty && selectedImagePath != null) {
//         //   newBooks.add({
//         //     'title': titleController.text.trim(),
//         //     'description': descController.text.trim(),
//         //     'author': authorController.text.trim(),
//         //     'pages': pagesController.text.trim(),
//         //     'reservation': reservationStatus,
//         //     'condition': bookCondition,
//         //     'image': selectedImagePath!,
//         //   });
//         // }
//         //
//         // if (newBooks.isNotEmpty) {
//         //   setState(() {
//         //     books.addAll(newBooks);
//         //   });
//         //   Navigator.of(context).pop();
//         // }
//       },
//       secondaryButtonText: 'إلغاء',
//       secondaryButtonIcon: Icons.close,
//       secondaryButtonAction: () => Navigator.pop(context),
//     );
//   }
//
//   Widget _buildImagePickerCard(
//       Function() onPickImage, String? imagePath, StateSetter setStateDialog) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//         side: BorderSide(color: Colors.grey.shade200),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: const [
//                 Icon(Icons.image, color: ConstColors.darkBlue),
//                 SizedBox(width: 8),
//                 Text('غلاف الكتاب', style: TextStyle(fontWeight: FontWeight.bold)),
//               ],
//             ),
//             const SizedBox(height: 12),
//             if (imagePath != null)
//               Container(
//                 height: 200, // ارتفاع ثابت
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: Colors.grey.shade300),
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(6),
//                   child: FittedBox(
//                     fit: BoxFit.contain, // سيظهر الصورة كاملة مع الحفاظ على النسب
//                     child: _buildBookImage(imagePath),
//                   ),
//                 ),
//               ),
//             const SizedBox(height: 12),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 icon: const Icon(Icons.upload),
//                 label: const Text('اختر صورة الغلاف'),
//                 onPressed: onPickImage,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: ConstColors.orange,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
}
