import 'package:flutter/material.dart';

class ConstColors{

  static const Color gray = Color(0xfff0f0f0) ;
  static const Color white = Color(0xffffffff);
  static const Color darkWhite = Color(0xfff9f9f9);

  static const Color lightBloue = Color(0xff399099) ;
  static const Color darkBlue = Color(0xff306f76) ;
  static const Color orange = Color(0xffe8a220) ;




}
// import 'dart:io';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:kccd_web/constant/colors.dart';
// import 'package:image_picker/image_picker.dart';
// import '../../component/dialog_component.dart';
// import '../../component/tableComponents.dart';
//
// class SectionBooksScreen extends StatefulWidget {
//   final String sectionTitle;
//
//   const SectionBooksScreen({super.key, required this.sectionTitle});
//
//   @override
//   State<SectionBooksScreen> createState() => _SectionBooksScreenState();
// }
//
// class _SectionBooksScreenState extends State<SectionBooksScreen> {
//   List<Map<String, dynamic>> books = [
//     {
//       'title': 'تعلم Flutter في 30 يوم',
//       'description': 'دليل شامل لتعلم تطوير تطبيقات Flutter',
//       'author': 'أحمد محمد',
//       'pages': '250',
//       'reservation': 'متاح',
//       'condition': 'جيدة',
//       'image': 'assets/images/b3.png',
//     },
//     {
//       'title': 'تعلم Flutter في 30 يوم',
//       'description': 'دليل شامل لتعلم تطوير تطبيقات Flutter',
//       'author': 'أحمد محمد',
//       'pages': '250',
//       'reservation': 'متاح',
//       'condition': 'جيدة',
//       'image': 'assets/images/bo1.png',
//     },
//     {
//       'title': 'تعلم Flutter في 30 يوم',
//       'description': 'دليل شامل لتعلم تطوير تطبيقات Flutter',
//       'author': 'أحمد محمد',
//       'pages': '250',
//       'reservation': 'متاح',
//       'condition': 'جيدة',
//       'image': 'assets/images/b5.png',
//     },
//     {
//       'title': 'تعلم Flutter في 30 يوم',
//       'description': 'دليل شامل لتعلم تطوير تطبيقات Flutter',
//       'author': 'أحمد محمد',
//       'pages': '250',
//       'reservation': 'متاح',
//       'condition': 'جيدة',
//       'image': 'assets/images/b6.png',
//     },
//     {
//       'title': 'مقدمة في الذكاء الاصطناعي',
//       'description': 'مفاهيم أساسية في AI',
//       'author': 'سارة يوسف',
//       'pages': '180',
//       'reservation': 'محجوز',
//       'condition': 'جيدة',
//       'image': 'assets/images/b4.png',
//     },
//     {
//       'title': 'هياكل البيانات في جافا',
//       'description': 'تحليل وتصميم البيانات',
//       'author': 'محمد الزهراني',
//       'pages': '320',
//       'reservation': 'متاح',
//       'condition': 'سيئة',
//       'image': 'assets/images/b5.png',
//     },
//   ];
//
//   final TextEditingController searchController = TextEditingController();
//   String filterStatus = 'الكل';
//   final List<String> filterOptions = ['الكل', 'متاح', 'محجوز'];
//   final ImagePicker _imagePicker = ImagePicker();
//
//   @override
//   Widget build(BuildContext context) {
//     List<Map<String, dynamic>> filteredBooks = books.where((book) {
//       if (filterStatus == 'الكل') return true;
//       return book['reservation'] == filterStatus;
//     }).toList();
//
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text("كتب قسم ${widget.sectionTitle}",
//               style: const TextStyle(fontWeight: FontWeight.bold)),
//           backgroundColor: ConstColors.darkBlue,
//           actions: [
//             IconButton(
//               icon: const Icon(Icons.add),
//               onPressed: _showAddBookDialog,
//               tooltip: 'إضافة كتاب جديد',
//             ),
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       controller: searchController,
//                       textAlign: TextAlign.right,
//                       decoration: InputDecoration(
//                         prefixIcon: const Icon(Icons.search),
//                         hintText: 'ابحث عن كتاب...',
//                         filled: true,
//                         fillColor: Colors.grey[100],
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 300),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                     decoration: BoxDecoration(
//                       color: Colors.grey[100],
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: DropdownButton<String>(
//                       value: filterStatus,
//                       icon: const Icon(Icons.filter_alt, color: ConstColors.orange),
//                       underline: Container(),
//                       items: filterOptions.map((String value) {
//                         return DropdownMenuItem<String>(
//                           value: value,
//                           child: Text(value),
//                         );
//                       }).toList(),
//                       onChanged: (newValue) {
//                         setState(() {
//                           filterStatus = newValue!;
//                         });
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Expanded(
//                 child: GridView.builder(
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 5,
//                     crossAxisSpacing: 14,
//                     mainAxisSpacing: 14,
//                     childAspectRatio: 0.6,
//                   ),
//                   itemCount: filteredBooks.length,
//                   itemBuilder: (context, index) {
//                     return buildBookCard(filteredBooks[index], index);
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget buildBookCard(Map<String, dynamic> book, int index) {
//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(12),
//         onTap: () => _showBookDetails(book, index),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               height: 300,
//               width: double.infinity,
//               child: ClipRRect(
//                 borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                 child: _buildBookImage(book['image']),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(10),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     book['title'],
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                       color: ConstColors.darkBlue,
//                     ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     book['author'],
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.grey[600],
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
//                         decoration: BoxDecoration(
//                           color: book['reservation'] == 'متاح'
//                               ? Colors.green.withOpacity(0.2)
//                               : Colors.orange.withOpacity(0.2),
//                           borderRadius: BorderRadius.circular(4),
//                         ),
//                         child: Text(
//                           book['reservation'],
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: book['reservation'] == 'متاح'
//                                 ? Colors.green
//                                 : Colors.orange,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                       const Spacer(),
//                       IconButton(
//                         icon: const Icon(Icons.info_outline, size: 20),
//                         onPressed: () => _showBookDetails(book, index),
//                         color: ConstColors.orange,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBookImage(String imagePath) {
//     if (imagePath.startsWith('assets/')) {
//       return Image.asset(imagePath, fit: BoxFit.contain);
//     } else if (kIsWeb) {
//       return Image.network(imagePath, fit: BoxFit.contain);
//     } else {
//       return Image.file(File(imagePath), fit: BoxFit.contain);
//     }
//   }
//
//   void _showBookDetails(Map<String, dynamic> book, int index) {
//     showCustomDialog(
//       context: context,
//       title: 'تفاصيل الكتاب',
//       customWidth: 500,
//       customHeight: 600,
//       contentBuilder: (_) => [
//         Column(
//           children: [
//             Container(
//               height: 250,
//               width: double.infinity,
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(8),
//                 child: _buildBookImage(book['image']),
//               ),
//             ),
//             const SizedBox(height: 20),
//             _buildDetailRow('اسم الكتاب:', book['title']),
//             _buildDetailRow('الوصف:', book['description']),
//             _buildDetailRow('المؤلف:', book['author']),
//             _buildDetailRow('عدد الصفحات:', book['pages']),
//             _buildDetailRow('حالة الحجز:', book['reservation'],
//                 color: book['reservation'] == 'متاح' ? Colors.green : Colors.orange),
//             _buildDetailRow('الحالة الفيزيائية:', book['condition'],
//                 color: book['condition'] == 'جيدة' ? Colors.blue : Colors.red),
//           ],
//         ),
//       ],
//       primaryButtonText: 'حذف الكتاب',
//       primaryButtonIcon: Icons.delete,
//       primaryButtonAction: () => _deleteBook(index),
//       secondaryButtonText: 'إغلاق',
//       secondaryButtonIcon: Icons.close,
//       secondaryButtonAction: () => Navigator.pop(context),
//     );
//   }
//
//   Widget _buildDetailRow(String label, String value, {Color? color}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             label,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               color: ConstColors.darkBlue,
//             ),
//           ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Text(
//               value,
//               style: TextStyle(
//                 color: color ?? Colors.black,
//                 fontSize: 16,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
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
//                     if (titleController.text.trim().isNotEmpty && selectedImagePath != null) {
//                       addCurrentBook();
//                     }
//
//                     if (newBooks.isNotEmpty) {
//                       setState(() {
//                         books.addAll(newBooks);
//                       });
//                       Navigator.of(context).pop();
//                     } else {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text('الرجاء إضافة كتاب واحد على الأقل'),
//                           duration: Duration(seconds: 2),
//                         ),
//                       );
//                     }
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
//         if (titleController.text.trim().isNotEmpty && selectedImagePath != null) {
//           newBooks.add({
//             'title': titleController.text.trim(),
//             'description': descController.text.trim(),
//             'author': authorController.text.trim(),
//             'pages': pagesController.text.trim(),
//             'reservation': reservationStatus,
//             'condition': bookCondition,
//             'image': selectedImagePath!,
//           });
//         }
//
//         if (newBooks.isNotEmpty) {
//           setState(() {
//             books.addAll(newBooks);
//           });
//           Navigator.of(context).pop();
//         }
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
//   Widget _buildBookInfoFields(
//       TextEditingController titleCtrl,
//       TextEditingController descCtrl,
//       TextEditingController authorCtrl,
//       TextEditingController pagesCtrl,
//       ) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//         side: BorderSide(color: Colors.grey.shade200),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             _buildTextField(titleCtrl, 'عنوان الكتاب', Icons.title),
//             const SizedBox(height: 16),
//             _buildTextField(descCtrl, 'الوصف', Icons.description, maxLines: 3),
//             const SizedBox(height: 16),
//             Row(
//               children: [
//                 Expanded(child: _buildTextField(authorCtrl, 'المؤلف', Icons.person)),
//                 const SizedBox(width: 16),
//                 Expanded(child: _buildTextField(pagesCtrl, 'عدد الصفحات', Icons.numbers, isNumber: true)),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField(
//       TextEditingController controller,
//       String label,
//       IconData icon, {
//         int maxLines = 1,
//         bool isNumber = false,
//       }) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: isNumber ? TextInputType.number : TextInputType.text,
//       maxLines: maxLines,
//       decoration: InputDecoration(
//         labelText: label,
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//         prefixIcon: Icon(icon, size: 20),
//       ),
//     );
//   }
//
//   Widget _buildConditionDropdowns(
//       String reservation,
//       String condition,
//       Function(String) onReservationChanged,
//       Function(String) onConditionChanged,
//       ) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//         side: BorderSide(color: Colors.grey.shade200),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           children: [
//             const SizedBox(width: 16),
//             Expanded(
//               child: _buildDropdownField(
//                 label: 'الحالة الفيزيائية',
//                 value: condition,
//                 items: ['جيدة', 'سيئة'],
//                 onChanged: onConditionChanged,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDropdownField({
//     required String label,
//     required String value,
//     required List<String> items,
//     required ValueChanged<String> onChanged,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
//         const SizedBox(height: 8),
//         Container(
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey.shade300),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           child: DropdownButton<String>(
//             value: value,
//             isExpanded: true,
//             underline: Container(),
//             items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
//             onChanged: (val) => onChanged(val!),
//           ),
//         ),
//       ],
//     );
//   }
//
//   void _deleteBook(int index) {
//     showCustomDialog(
//       context: context,
//       title: 'تأكيد الحذف',
//       customWidth: 350,
//       customHeight: 200,
//       contentBuilder: (_) => [
//         const Text(
//           'هل أنت متأكد من حذف هذا الكتاب؟',
//           style: TextStyle(fontSize: 16),
//         ),
//       ],
//       primaryButtonText: 'حذف',
//       primaryButtonIcon: Icons.delete,
//       primaryButtonAction: () {
//         setState(() {
//           books.removeAt(index);
//         });
//         Navigator.of(context).pop();
//       },
//       secondaryButtonText: 'إلغاء',
//       secondaryButtonIcon: Icons.close,
//       secondaryButtonAction: () => Navigator.pop(context),
//     );
//   }
// }