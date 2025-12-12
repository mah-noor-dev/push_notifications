import 'package:get/get.dart';
import '../models/class_model.dart';
import '../services/firestore_service.dart';

class ClassController extends GetxController {
  final FirestoreService service = FirestoreService();
  var classList = <ClassModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchClasses();
  }

  void fetchClasses() {
    service.getClassesStream().listen((snapshot) {
      classList.value = snapshot.docs
          .map((doc) => ClassModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    });
  }

  Future<void> addClass(String name) async {
    if (name.isEmpty) return;
    await service.addClass(name);
  }

  Future<void> deleteClass(String id) async {
    await service.deleteClass(id);
  }

  Future<void> updateClass(String id, String name) async {
    if (name.isEmpty) return;
    await service.updateClass(id, name);
  }
}