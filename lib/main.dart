import 'package:flutter/material.dart';
import 'package:sample_project/screens/home_screen.dart';
import 'package:sample_project/widgets/theme.dart';


final ThemeStream themeStream = ThemeStream();

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ThemeMode>(
      stream: themeStream.themeStream,
      initialData: themeStream.initialTheme,
      builder: (context, snapshot) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: snapshot.data,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          home: HomeScreen(),
        );
      },
    );
  }
}
