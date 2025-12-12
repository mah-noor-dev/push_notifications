import 'package:get/get.dart';
import '../views/add_class_view.dart';
import '../views/add_student_view.dart';
import '../views/class_list_view.dart';
import '../views/student_list_view.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: '/',
      page: () => ClassListView(),
    ),
    GetPage(
      name: '/add-class',
      page: () => AddClassView(),
    ),
    GetPage(
      name: '/students',
      page: () {
        final arguments = Get.arguments as Map<String, dynamic>? ?? {};
        final classId = arguments['classId'] ?? '';
        final className = arguments['className'] ?? '';
        return StudentListView(classId: classId, className: className);
      },
    ),
    GetPage(
      name: '/add-student',
      page: () {
        final arguments = Get.arguments as Map<String, dynamic>? ?? {};
        final classId = arguments['classId'] ?? '';
        final className = arguments['className'] ?? '';
        return AddStudentView(classId: classId, className: className);
      },
    ),
  ];
}