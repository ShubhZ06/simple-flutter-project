import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/student.dart';

/// Firebase service class for CRUD operations on Student data
class FirebaseService {
  // Reference to the 'students' collection in Firestore
  final CollectionReference _studentsCollection =
      FirebaseFirestore.instance.collection('students');

  /// Add a new student to Firestore
  /// Returns the document ID of the newly created student
  Future<String> addStudent(Student student) async {
    try {
      DocumentReference docRef = await _studentsCollection.add(student.toJson());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add student: $e');
    }
  }

  /// Get a stream of all students from Firestore
  /// Returns real-time updates whenever data changes
  Stream<List<Student>> getStudents() {
    return _studentsCollection
        .orderBy('name')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Student.fromJson(
          doc.id,
          doc.data() as Map<String, dynamic>,
        );
      }).toList();
    });
  }

  /// Update an existing student in Firestore
  Future<void> updateStudent(Student student) async {
    if (student.id == null) {
      throw Exception('Student ID cannot be null for update');
    }
    try {
      await _studentsCollection.doc(student.id).update(student.toJson());
    } catch (e) {
      throw Exception('Failed to update student: $e');
    }
  }

  /// Delete a student from Firestore
  Future<void> deleteStudent(String id) async {
    try {
      await _studentsCollection.doc(id).delete();
    } catch (e) {
      throw Exception('Failed to delete student: $e');
    }
  }

  /// Get a single student by ID
  Future<Student?> getStudentById(String id) async {
    try {
      DocumentSnapshot doc = await _studentsCollection.doc(id).get();
      if (doc.exists) {
        return Student.fromJson(doc.id, doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get student: $e');
    }
  }
}
