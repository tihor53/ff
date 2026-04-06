import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: App()));

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  List<dynamic> posts = [];
  bool loading = false;

  Future<void> getData() async {
    setState(() => loading = true);
    try {
      final client = HttpClient();
      final request = await client.getUrl(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();
      client.close();

      setState(() {
        posts = jsonDecode(body) as List<dynamic>;
        loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to fetch data')));
    }
  }

  Future<void> postData() async {
    try {
      final client = HttpClient();
      final request = await client.postUrl(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode({'title': 'New', 'body': 'Data'}));
      await request.close();
      client.close();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Posted sample data')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to post data')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HTTP')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: posts.length,
              itemBuilder: (_, i) => ListTile(title: Text(posts[i]['title'] as String)),
            ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'download',
            onPressed: getData,
            child: const Icon(Icons.download),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'send',
            onPressed: postData,
            child: const Icon(Icons.send),
          ),
        ],
      ),
    );
  }
}
