class ClassModel {
  String id;
  String name;

  ClassModel({required this.id, required this.name});

  Map<String, dynamic> toMap() => {"name": name};

  factory ClassModel.fromMap(Map<String, dynamic> data, String docId) {
    return ClassModel(id: docId, name: data["name"]);
  }
}