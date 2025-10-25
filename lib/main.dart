// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/trademark_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const TrademarkApp());
}

class TrademarkApp extends StatelessWidget {
  const TrademarkApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TrademarkProvider(),
      child: MaterialApp(
        title: 'Trademark App',
        theme: ThemeData(
          primarySwatch: Colors.teal,
          appBarTheme: const AppBarTheme(centerTitle: true),
        ),
        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
