// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

/// Service for fetching movies from TMDb API
class MovieService {
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  // ignore: unused_field
  static const String _apiKey = '3eb22e1d0423ccd6101ecfaa50a35706';
  static const String _accessToken =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIzZWIyMmUxZDA0MjNjY2Q2MTAxZWNmYWE1MGEzNTcwNiIsIm5iZiI6MTc2NTEzMDIxMi43MzUwMDAxLCJzdWIiOiI2OTM1YmZlNGUyMzU5YmY3M2EyNDNkMjEiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.sjmx3939GU5FoAYudAsx8bShemtgW4JgIyZSEIxeJt8';

  static Map<String, String> get _headers => {
    'Authorization': 'Bearer $_accessToken',
    'Content-Type': 'application/json;charset=utf-8',
  };

  /// Fetch popular movies
  static Future<List<Movie>> getPopularMovies({int page = 1}) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/movie/popular?language=th-TH&page=$page'),
        headers: _headers,
      );
      return _parseMovieList(response);
    } catch (e) {
      print('Error fetching popular movies: $e');
      return [];
    }
  }

  /// Fetch trending movies (this week)
  static Future<List<Movie>> getTrendingMovies() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/trending/movie/week?language=th-TH'),
        headers: _headers,
      );
      return _parseMovieList(response);
    } catch (e) {
      print('Error fetching trending movies: $e');
      return [];
    }
  }

  /// Fetch top rated movies
  static Future<List<Movie>> getTopRatedMovies({int page = 1}) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/movie/top_rated?language=th-TH&page=$page'),
        headers: _headers,
      );
      return _parseMovieList(response);
    } catch (e) {
      print('Error fetching top rated movies: $e');
      return [];
    }
  }

  /// Fetch now playing movies
  static Future<List<Movie>> getNowPlayingMovies() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/movie/now_playing?language=th-TH'),
        headers: _headers,
      );
      return _parseMovieList(response);
    } catch (e) {
      print('Error fetching now playing movies: $e');
      return [];
    }
  }

  /// Fetch upcoming movies
  static Future<List<Movie>> getUpcomingMovies() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/movie/upcoming?language=th-TH'),
        headers: _headers,
      );
      return _parseMovieList(response);
    } catch (e) {
      print('Error fetching upcoming movies: $e');
      return [];
    }
  }

  /// Search movies by query
  static Future<List<Movie>> searchMovies(String query) async {
    if (query.isEmpty) return [];
    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/search/movie?query=${Uri.encodeComponent(query)}&language=th-TH',
        ),
        headers: _headers,
      );
      return _parseMovieList(response);
    } catch (e) {
      print('Error searching movies: $e');
      return [];
    }
  }

  /// Fetch movie details by ID
  static Future<Movie?> getMovieDetails(int movieId) async {
    try {
      final response = await http.get(
        Uri.parse(
          '$_baseUrl/movie/$movieId?language=th-TH&append_to_response=credits,videos',
        ),
        headers: _headers,
      );
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return _parseMovieDetails(json);
      }
      return null;
    } catch (e) {
      print('Error fetching movie details: $e');
      return null;
    }
  }

  /// Parse movie list from API response
  static List<Movie> _parseMovieList(http.Response response) {
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final results = json['results'] as List<dynamic>;
      return results.map((item) => Movie.fromTmdb(item)).toList();
    }
    return [];
  }

  /// Parse detailed movie from API response
  static Movie _parseMovieDetails(Map<String, dynamic> json) {
    // Extract genres
    final genres =
        (json['genres'] as List<dynamic>?)
            ?.map((g) => g['name'] as String)
            .toList() ??
        [];

    // Extract director from credits
    String director = 'Unknown';
    final crew = json['credits']?['crew'] as List<dynamic>?;
    if (crew != null) {
      final directorData = crew.firstWhere(
        (c) => c['job'] == 'Director',
        orElse: () => null,
      );
      if (directorData != null) {
        director = directorData['name'] ?? 'Unknown';
      }
    }

    // Extract cast
    final castData = json['credits']?['cast'] as List<dynamic>?;
    final cast =
        castData?.take(5).map((c) => c['name'] as String).toList() ?? [];

    // Extract trailer
    String trailer = '';
    final videos = json['videos']?['results'] as List<dynamic>?;
    if (videos != null && videos.isNotEmpty) {
      final trailerData = videos.firstWhere(
        (v) => v['type'] == 'Trailer' && v['site'] == 'YouTube',
        orElse: () => videos.first,
      );
      trailer = 'https://www.youtube.com/watch?v=${trailerData['key']}';
    }

    // Calculate duration
    final runtime = json['runtime'] as int?;
    String duration = '2h 0m';
    if (runtime != null && runtime > 0) {
      final hours = runtime ~/ 60;
      final minutes = runtime % 60;
      duration = '${hours}h ${minutes}m';
    }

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
      rating: ((json['vote_average'] ?? 0.0) / 2).toDouble(),
      genre: genres.isNotEmpty ? genres.first : 'Unknown',
      year: _extractYear(json['release_date']),
      duration: duration,
      director: director,
      cast: cast,
      trailer: trailer,
      views: json['vote_count'] ?? 0,
    );
  }

  /// Extract year from date string
  static int _extractYear(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 0;
    try {
      return int.parse(dateString.split('-').first);
    } catch (_) {
      return 0;
    }
  }
}
