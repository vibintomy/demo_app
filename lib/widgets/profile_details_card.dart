import 'package:flutter/material.dart';
import 'package:sample_project/models/student_profile.dart';

class ProfileDetailsCard extends StatelessWidget {
  final StudentProfile student;

  const ProfileDetailsCard({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: 300,
      decoration: BoxDecoration(
        color: Colors.greenAccent[200],
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey[300]!,
            blurRadius: 3,
            spreadRadius: 3,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Name: ${student.name}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Text(
            'Email: ${student.email}',
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w700, color: Colors.blue),
          ),
          const SizedBox(height: 10),
          Text(
            'ID: ${student.studentsId}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
