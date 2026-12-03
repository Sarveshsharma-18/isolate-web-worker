import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import 'user_worker.dart';

void main() {
  runApp(MaterialApp(home: UserScreen()));
}

//for web isolate worker

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final Dio dio = Dio();

  List<dynamic> users = [];
  bool loading = false;

  Future<void> fetchUsers() async {
    setState(() => loading = true);

    try {
      // 1. API call
      final response = await dio.get(
        'https://jsonplaceholder.typicode.com/users',
        options: Options(responseType: ResponseType.plain),
      );

      // 2. Parse JSON using Web Worker
      final result = await parseUsersInWorker(response.data as String);

      // 3. Update UI
      if (!mounted) return;

      setState(() {
        users = result;
      });
    } catch (e) {
      debugPrint('Error: $e');
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),

      body: Column(
        children: [
          ElevatedButton(
            onPressed: loading ? null : fetchUsers,
            child: const Text('Fetch Users'),
          ),

          if (loading) const CircularProgressIndicator(),

          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];

                return ListTile(
                  title: Text(user['name']),
                  subtitle: Text(user['email']),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
