import 'package:flutter/material.dart';
import 'package:maleva_reads/pages/home_page.dart';
import 'package:maleva_reads/theme/theme.dart';
import 'package:maleva_reads/theme/util.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final textTheme = createTextTheme(context, "Roboto", "Merriweather");
    MaterialTheme theme = MaterialTheme(textTheme);

    return MaterialApp(
      title: 'Flutter Demo',
      theme: theme.light(),
      darkTheme: theme.dark(),
      themeMode: ThemeMode.system,

      home: HomePage(),
    );
  }
}
