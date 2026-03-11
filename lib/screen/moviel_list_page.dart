import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/models/movie_model.dart';
import 'movie_detail_page.dart';

class MovieListPage extends StatefulWidget {

  final String username;

  const MovieListPage({super.key, required this.username});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Welcome, ${widget.username}"),
      ),

      body: ListView.builder(
        itemCount: movieList.length,
        itemBuilder: (context, index) {

          final movie = movieList[index];

          return Card(
            elevation: 5,
            margin: const EdgeInsets.all(10),
            child: ListTile(

              leading: Image.network(
                movie.imgUrl,
                width: 50,
                fit: BoxFit.cover,
              ),

              title: Text("${movie.title} (${movie.year})"),

              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.genre),
                  Text("⭐ ${movie.rating}/10"),
                ],
              ),

              
              trailing: IconButton(

                icon: Icon(
                  MovieModel.savedMovies.contains(movie)
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                  color: MovieModel.savedMovies.contains(movie)
                      ? Colors.blue
                      : Colors.grey,
                ),

                onPressed: () {

                  setState(() {

                    if (MovieModel.savedMovies.contains(movie)) {

                      MovieModel.savedMovies.remove(movie);

                    } else {

                      MovieModel.savedMovies.add(movie);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${movie.title} ditambahkan ke daftar"),
                        ),
                      );
                    }

                  });

                },
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieDetailPage(movie: movie),
                  ),
                );
              },

            ),
          );
        },
      ),
    );
  }
}