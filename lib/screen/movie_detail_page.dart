import 'package:flutter/material.dart';
import '../models/movie_model.dart';

class MovieDetailPage extends StatelessWidget {

  final MovieModel movie;

  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Movie Detail"),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.network(movie.imgUrl),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "${movie.title} (${movie.year})",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text("Genre: ${movie.genre}"),
                  Text("Director: ${movie.director}"),

                  const SizedBox(height: 10),

                  Text("Cast: ${movie.casts.join(", ")}"),

                  const SizedBox(height: 10),

                  Text("⭐ Rating: ${movie.rating}/10"),

                  const SizedBox(height: 20),

                  const Text(
                    "Synopsis",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(movie.synopsis),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}