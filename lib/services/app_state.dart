import 'package:flutter/material.dart';

/// App State Manager - shared state across screens
class AppState {
  // Favorite movie IDs
  static Set<int> favoriteMovieIds = {};

  // Current selected profile
  static UserProfile? currentProfile;

  // User profiles list
  static List<UserProfile> profiles = [
    UserProfile(
      id: 'profile_1',
      name: 'คุณ',
      avatar: '😊',
      color: Color(0xFFE50914),
    ),
    UserProfile(
      id: 'profile_2',
      name: 'เด็กๆ',
      avatar: '🧒',
      color: Color(0xFF2196F3),
      isKidsProfile: true,
    ),
    UserProfile(
      id: 'profile_3',
      name: 'แฟน',
      avatar: '💕',
      color: Color(0xFFE91E63),
    ),
  ];

  static void toggleFavorite(int movieId) {
    if (favoriteMovieIds.contains(movieId)) {
      favoriteMovieIds.remove(movieId);
    } else {
      favoriteMovieIds.add(movieId);
    }
  }

  static bool isFavorite(int movieId) {
    return favoriteMovieIds.contains(movieId);
  }
}

/// User Profile Model
class UserProfile {
  final String id;
  String name;
  String avatar;
  final Color color;
  final bool isKidsProfile;

  UserProfile({
    required this.id,
    required this.name,
    required this.avatar,
    required this.color,
    this.isKidsProfile = false,
  });
}
