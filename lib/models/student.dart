/// Student model class for Firebase Firestore
class Student {
  final String? id;
  final String name;
  final String rollNumber;
  final String course;
  final String email;

  Student({
    this.id,
    required this.name,
    required this.rollNumber,
    required this.course,
    required this.email,
  });

  /// Convert Student object to JSON map for Firestore
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'rollNumber': rollNumber,
      'course': course,
      'email': email,
    };
  }

  /// Create Student object from Firestore document
  factory Student.fromJson(String id, Map<String, dynamic> json) {
    return Student(
      id: id,
      name: json['name'] ?? '',
      rollNumber: json['rollNumber'] ?? '',
      course: json['course'] ?? '',
      email: json['email'] ?? '',
    );
  }

  /// Create a copy of Student with updated fields
  Student copyWith({
    String? id,
    String? name,
    String? rollNumber,
    String? course,
    String? email,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      rollNumber: rollNumber ?? this.rollNumber,
      course: course ?? this.course,
      email: email ?? this.email,
    );
  }
}
