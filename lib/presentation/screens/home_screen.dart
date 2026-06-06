import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          ListTile(
            title: Text('Counter Cubit Screen'),
            subtitle: Text('This is the counter cubit screen'),
            trailing: Icon(Icons.countertops_outlined),
            onTap: () => context.push('/cubits'),
          ),
          ListTile(
            title: Text('Counter Bloc Screen'),
            subtitle: Text('This is the counter bloc screen'),
            trailing: Icon(Icons.countertops_outlined),
            onTap: () => context.push('/blocs'),
          ),
        ],
      ),
    );
  }
}
