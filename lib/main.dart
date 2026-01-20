import 'package:hive_flutter/hive_flutter.dart';
import 'package:aspirasi_1/input_aspirasi.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('aspirasi');
  runApp(const MyKisah());
}

class MyKisah extends StatelessWidget {
  const MyKisah({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: inputAspirasi(),
    );
  }
}
