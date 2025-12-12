class StudentModel {
  String id;
  String name;
  String classId;

  StudentModel({
    required this.id,
    required this.name,
    required this.classId,
  });

  Map<String, dynamic> toMap() => {
    "name": name,
    "classId": classId,
  };

  factory StudentModel.fromMap(Map<String, dynamic> data, String docId) {
    return StudentModel(
      id: docId,
      name: data["name"],
      classId: data["classId"],
    );
  }
}