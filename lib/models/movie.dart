/// Movie model representing a movie from TMDb API
class Movie {
  final int id;
  final String title;
  final String imageUrl;
  final String backdropUrl;
  final String description;
  final double rating;
  final String genre;
  final int year;
  final String duration;
  final String director;
  final List<String> cast;
  final String trailer;
  List<Review> reviews;
  bool isFavorite;
  int views;

  Movie({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.backdropUrl,
    required this.description,
    required this.rating,
    required this.genre,
    required this.year,
    required this.duration,
    required this.director,
    required this.cast,
    required this.trailer,
    List<Review>? reviews,
    this.isFavorite = false,
    this.views = 0,
  }) : reviews = reviews ?? [];

  /// Create Movie from TMDb API JSON response
  factory Movie.fromTmdb(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? json['name'] ?? 'Unknown',
      imageUrl: json['poster_path'] != null
          ? 'https://image.tmdb.org/t/p/w500${json['poster_path']}'
          : 'https://via.placeholder.com/500x750?text=No+Image',
      backdropUrl: json['backdrop_path'] != null
          ? 'https://image.tmdb.org/t/p/w780${json['backdrop_path']}'
          : 'https://via.placeholder.com/780x439?text=No+Image',
      description: json['overview'] ?? 'ไม่มีคำอธิบาย',
      rating: ((json['vote_average'] ?? 0.0) / 2)
          .toDouble(), // Convert 10-point to 5-point
      genre: _extractGenre(json['genre_ids']),
      year: _extractYear(json['release_date'] ?? json['first_air_date']),
      duration: '2h 0m', // TMDb doesn't provide this in list endpoints
      director: 'Unknown',
      cast: [],
      trailer: '',
      views: json['vote_count'] ?? 0,
    );
  }

  static String _extractGenre(List<dynamic>? genreIds) {
    if (genreIds == null || genreIds.isEmpty) return 'Unknown';
    // Map common TMDb genre IDs
    const genreMap = {
      28: 'Action',
      12: 'Adventure',
      16: 'Animation',
      35: 'Comedy',
      80: 'Crime',
      99: 'Documentary',
      18: 'Drama',
      10751: 'Family',
      14: 'Fantasy',
      36: 'History',
      27: 'Horror',
      10402: 'Music',
      9648: 'Mystery',
      10749: 'Romance',
      878: 'Sci-Fi',
      10770: 'TV Movie',
      53: 'Thriller',
      10752: 'War',
      37: 'Western',
    };
    return genreMap[genreIds.first] ?? 'Unknown';
  }

  static int _extractYear(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 0;
    try {
      return int.parse(dateString.split('-').first);
    } catch (_) {
      return 0;
    }
  }
}

/// Review model for movie reviews
class Review {
  final String id;
  final String username;
  final String avatar;
  final double rating;
  final String comment;
  final DateTime date;
  int likes;
  bool isVerified;
  final String profileId; // Which profile wrote this review

  Review({
    String? id,
    required this.username,
    required this.avatar,
    required this.rating,
    required this.comment,
    required this.date,
    this.likes = 0,
    this.isVerified = false,
    this.profileId = 'default',
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString();
}
