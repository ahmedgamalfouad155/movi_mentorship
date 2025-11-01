class MovieModel {
  final String title;
  final String overview;
  final double rating;
  final String? posterUrl;

  MovieModel({
    required this.title,
    required this.overview,
    required this.rating,
    this.posterUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'overview': overview,
      'vote_average': rating,
      'poster_path': posterUrl,
    };
  }

  factory MovieModel.fromJson(Map<String, dynamic> map) {
    return MovieModel(
      title: map['title'] ?? 'Unknown',
      overview: map['overview'] ?? '',
      rating: (map['vote_average'] ?? 0).toDouble(),
      posterUrl: map['poster_path'],
    );
  }
}
