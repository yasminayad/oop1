void main() {
  Movie movie1 = Movie("Casino Royale", "Eon Productions", "PG-13");
  Movie movie2 = Movie("The Dark Knight", "Warner Bros.", "PG");
  Movie movie3 = Movie.C2("Finding Nemo", "Pixar Animation Studios");

  List<Movie> movies = [movie1, movie2, movie3];
  List<Movie> pgMovies = movie1.getPG(movies);
  print(pgMovies);


  //To print the names of the PG movies
  for (int i = 0; i < pgMovies.length; i++) {
    print(pgMovies[i].title);
  }
}

class Movie {
  String title;
  String studio;
  String rating;

  Movie(this.title, this.studio, this.rating);
  Movie.C2(this.title, this.studio, {this.rating = "PG"});

  List<Movie> getPG(List<Movie> movies) {
    List<Movie> PGmovies = [];
    for (int i = 0; i < movies.length; i++) {
      if (movies[i].rating.contains("PG")) {
        PGmovies.add(movies[i]);
      }
    }
    return PGmovies;
  }
}
