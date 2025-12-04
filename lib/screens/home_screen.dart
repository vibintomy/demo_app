import 'package:flutter/material.dart';
import 'package:sample_project/models/student_profile.dart';
import 'package:sample_project/widgets/counter.dart';
import 'package:sample_project/widgets/profile_image.dart';
import 'package:sample_project/widgets/profile_details_card.dart';
import 'package:sample_project/widgets/theme.dart';

import 'package:sample_project/main.dart'; 
class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CounterStream counterStream = CounterStream();

  final StudentProfile student = StudentProfile(
    name: 'vibin',
    email: 'vibin@mail.com',
    studentsId: '1234',
    major: 'Software Development',
  );

  @override
  void dispose() {
    counterStream.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        actions: [
          // THEME TOGGLE SWITCH
          StreamBuilder<ThemeMode>(
            stream: themeStream.themeStream,
            initialData: themeStream.initialTheme,
            builder: (context, snapshot) {
              bool isDark = snapshot.data == ThemeMode.dark;
              return Switch(
                value: isDark,
                onChanged: (val) {
                  themeStream.toggleTheme();
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          Center(child: ProfileImage()),

          const SizedBox(height: 30),
          ProfileDetailsCard(student: student),
          const SizedBox(height: 30),

          /// Counter Stream
          StreamBuilder<int>(
            stream: counterStream.counterStream,
            initialData: 0,
            builder: (context, snapshot) {
              return Text(
                "Counter: ${snapshot.data}",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counterStream.increment();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
