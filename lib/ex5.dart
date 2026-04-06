import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: MovieUI()));

class MovieUI extends StatelessWidget {
  const MovieUI({super.key});

  static final List<Map<String, Object>> movies = [
    {'name': 'The Shawshank Redemption', 'rating': 3},
    {'name': 'The GodFather', 'rating': 5},
    {'name': 'The Dark Knight', 'rating': 4},
  ];

  Widget stars(int rating) {
    return Row(
      children: List.generate(
        5,
        (i) => Icon(
          i < rating ? Icons.star : Icons.star_border,
          color: Colors.orange,
          size: 18,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movies')),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (c, i) {
          final movie = movies[i];
          final rating = movie['rating'] as int;
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.movie, size: 50),
              title: Text(movie['name'] as String),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  stars(rating),
                  Text('Rating: $rating'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
