import 'package:sample_project/models/user.dart';

class StudentProfile extends User {
  String studentsId;
  String major;
  StudentProfile({
    required String name,
    required String email,
    required this. studentsId,
    required this. major,
  }) : super(name: name, email: email);

  @override  
  String getInfo() {
   return "Student: $name\nMajor: $major\nStudent ID: $studentsId";
    
  }
}
