import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/item_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ห่อหุ้มแอปด้วย Provider เพื่อให้ทุกหน้าจอเข้าถึงข้อมูลได้
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ItemProvider())],
      child: MaterialApp(
        title: 'Travel Check',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
