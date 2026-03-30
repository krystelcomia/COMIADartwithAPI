class Student {
  String id;
  String name;

  Student({required this.id, required this.name});

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'].toString(),
      name: json['name'],
    );
  }

  Map<String, String> toJson() {
    return {'id': id, 'name': name};
  }
}