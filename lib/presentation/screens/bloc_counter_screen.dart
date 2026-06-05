import 'package:flutter/material.dart';

class BlocCounterScreen extends StatelessWidget {
  const BlocCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bloc Counter Screen')),
      body: const Center(child: Text('Counter Value: 0')),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(heroTag: 1, onPressed: () {}, child: const Text('+3')),
          SizedBox(height: 10),
          FloatingActionButton(heroTag: 2, onPressed: () {}, child: const Text('+2')),
          SizedBox(height: 10),
          FloatingActionButton(heroTag: 3, onPressed: () {}, child: const Text('+1')),
        ],
      ),
    );
  }
}
