import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kccd_web/constant/colors.dart';

import '../../Save_thing.dart';
import '../../bloc/ DeleteBook/DeleteBookCubit.dart';
import '../../bloc/ ShowAllBooks/ShowAllBooksCubit.dart';
import '../../bloc/ ShowAllBooks/ShowAllBooksState.dart';
import '../../bloc/AddBook cubit/AddBookCubit.dart';
import '../../bloc/ShowOneBook/ShowOneBookCubit.dart';
import '../../bloc/ShowOneBook/ShowOneBookState.dart';
import '../../bloc/SearchBooks/SearchBooksCubit.dart';
import '../../bloc/SearchBooks/SearchBooksState.dart';
import '../../component/dialog_component.dart';
import '../../models/ShowAllBooksModel.dart' as ShowAllBooks;
import '../../shared/network/end_point.dart';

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
  late AddBookCubit _addBookCubit;
  late DeleteBookCubit _deleteBookCubit;
  late SearchBooksCubit _searchBooksCubit;

  @override
  void initState() {
    super.initState();
    _cubit = ShowAllBooksCubit();
    _addBookCubit = AddBookCubit();
    _deleteBookCubit = DeleteBookCubit();
    _searchBooksCubit = SearchBooksCubit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _cubit.getAllBooks(widget.sectionId);
    });
  }

  @override
  void dispose() {
    _cubit.close();
    _addBookCubit.close();
    _deleteBookCubit.close();
    _searchBooksCubit.close();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => _cubit),
        BlocProvider(create: (_) => _addBookCubit),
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
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: _buildBookImage(book.coverPhoto),
              ),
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
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                details.coverPhoto!.startsWith('http')
                                    ? details.coverPhoto!
                                    : '$BaseUrl/${details.coverPhoto!}',
                                width: 200,
                                height: 300,
                                fit: BoxFit.cover,
                                loadingBuilder: (context, child, progress) =>
                                progress == null ? child : const CircularProgressIndicator(),
                                errorBuilder: (_, __, ___) => _buildPlaceholderImage(),
                              ),
                            ),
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
  void showTopLeftSnackbar(BuildContext context, String message) {
    final overlay = Overlay.of(context);
    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 50,
        left: 20,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2)),
              ],
            ),
            child: Text(message,
                style: GoogleFonts.cairo(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );

    overlay?.insert(overlayEntry);
    Future.delayed(const Duration(seconds: 3), () => overlayEntry.remove());
  }
}
