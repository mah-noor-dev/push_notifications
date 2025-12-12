import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference classes = FirebaseFirestore.instance.collection("classes");
  final CollectionReference students = FirebaseFirestore.instance.collection("students");

  // CREATE
  Future<void> addClass(String name) => classes.add({"name": name});

  Future<void> addStudent(String name, String classId) =>
      students.add({"name": name, "classId": classId});

  // READ
  Stream<QuerySnapshot> getClassesStream() => classes.snapshots();
  Stream<QuerySnapshot> getStudentsStream() => students.snapshots();

  // UPDATE
  Future<void> updateClass(String id, String name) =>
      classes.doc(id).update({"name": name});

  Future<void> updateStudent(String id, String name) =>
      students.doc(id).update({"name": name});

  // DELETE
  Future<void> deleteClass(String id) => classes.doc(id).delete();
  Future<void> deleteStudent(String id) => students.doc(id).delete();
}