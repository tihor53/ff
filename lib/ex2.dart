import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Demo')),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.flutter_dash, size: 80),
              SizedBox(height: 12),
              Text('Welcome to Flutter'),
              Text('Exercise 2'),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: _noop,
                child: Text('Get Started'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _noop() {}
