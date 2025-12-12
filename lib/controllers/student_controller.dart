import 'package:get/get.dart';
import '../models/student.dart';
import '../services/firestore_service.dart';

class StudentController extends GetxController {
  final FirestoreService service = FirestoreService();
  var studentList = <StudentModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchStudents();
  }

  void fetchStudents() {
    service.getStudentsStream().listen((snapshot) {
      studentList.value = snapshot.docs
          .map((doc) => StudentModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    });
  }

  Future<void> addStudent(String name, String classId) async {
    if (name.isEmpty) return;
    await service.addStudent(name, classId);
  }

  Future<void> deleteStudent(String id) async {
    await service.deleteStudent(id);
  }

  Future<void> updateStudent(String id, String name) async {
    if (name.isEmpty) return;
    await service.updateStudent(id, name);
  }
}