import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/student_controller.dart';
import 'add_student_view.dart';

class StudentListView extends StatelessWidget {
  final String classId;
  final String className;
  final StudentController controller = Get.put(StudentController());

  StudentListView({required this.classId, required this.className});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Students in $className"),
        backgroundColor: Colors.deepPurple,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => AddStudentView(classId: classId, className: className)),
        child: Icon(Icons.add),
        backgroundColor: Colors.deepPurple,
      ),
      body: Obx(() {
        final students = controller.studentList
            .where((student) => student.classId == classId)
            .toList();

        if (students.isEmpty) {
          return Center(
            child: Text(
              "No Students in this Class",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            final student = students[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: ListTile(
                leading: Icon(Icons.person, color: Colors.blue),
                title: Text(
                  student.name,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteStudent(student.id, student.name),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  void _deleteStudent(String id, String name) {
    Get.defaultDialog(
      title: "Delete Student",
      middleText: "Are you sure you want to delete $name?",
      textConfirm: "Yes",
      textCancel: "No",
      confirmTextColor: Colors.white,
      onConfirm: () {
        controller.deleteStudent(id);
        Get.back();
      },
    );
  }
}