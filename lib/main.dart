import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/model/favourite_model.dart';
import 'package:to_do_list/pages/login_screen/login_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => FavouriteModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'To Do List',
        home: LoginScreen(),
        theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
            platform: TargetPlatform.iOS),
      ),
    );
  }
}
