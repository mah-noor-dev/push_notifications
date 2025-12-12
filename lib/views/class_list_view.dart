import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/class_controller.dart';
import 'student_list_view.dart';
import 'add_class_view.dart';

class ClassListView extends StatelessWidget {
  final ClassController controller = Get.put(ClassController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Classes"),
        backgroundColor: Colors.deepPurple,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => AddClassView()),
        child: Icon(Icons.add),
        backgroundColor: Colors.deepPurple,
      ),
      body: Obx(() {
        if (controller.classList.isEmpty) {
          return Center(
            child: Text(
              "No Classes Added Yet",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.classList.length,
          itemBuilder: (context, index) {
            final classData = controller.classList[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: ListTile(
                leading: Icon(Icons.class_, color: Colors.deepPurple),
                title: Text(
                  classData.name,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteClass(classData.id, classData.name),
                ),
                onTap: () => Get.to(() => StudentListView(classId: classData.id, className: classData.name)),
              ),
            );
          },
        );
      }),
    );
  }

  void _deleteClass(String id, String name) {
    Get.defaultDialog(
      title: "Delete Class",
      middleText: "Are you sure you want to delete $name?",
      textConfirm: "Yes",
      textCancel: "No",
      confirmTextColor: Colors.white,
      onConfirm: () {
        controller.deleteClass(id);
        Get.back();
      },
    );
  }
}