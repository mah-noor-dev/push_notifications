import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/class_controller.dart';

class AddClassView extends StatelessWidget {
  final ClassController controller = Get.find<ClassController>();
  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Class"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Class Name",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.class_),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isNotEmpty) {
                  controller.addClass(nameController.text.trim());
                  Get.back();
                } else {
                  Get.snackbar(
                    "Error",
                    "Please enter class name",
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text(
                "Save Class",
                style: TextStyle(fontSize: 16),
              ),
            )
          ],
        ),
      ),
    );
  }
}