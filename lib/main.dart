import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:four_one_game/data/database_helper.dart';
import 'package:four_one_game/firebase_options.dart';
import 'package:four_one_game/screen/home_screen.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Four One',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: FutureBuilder(
          future: getData(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Scaffold(
                appBar: AppBar(
                  title: const Text('Loading Screen'),
                ),
                body: const Center(
                  child: CircularProgressIndicator(),
                ),
              );
            } else if (snapshot.hasError) {
              return Scaffold(
                appBar: AppBar(
                  title: const Text('Error'),
                ),
                body: Center(
                  child: Text('Error: ${snapshot.error}'),
                ),
              );
            } else {
              return const HomeScreen(title: 'Four One');
            }
          }),
    );
  }

  Future<void> getData() async {
    DatabaseHelper databaseHelper = DatabaseHelper();
    await databaseHelper.loadLevels();
  }
}
