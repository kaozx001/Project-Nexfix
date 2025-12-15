import 'package:flutter/material.dart';

/// User profile model for multi-profile support
class UserProfile {
  final String id;
  final String name;
  final String avatar;
  final Color color;
  final bool isKidsProfile;

  const UserProfile({
    required this.id,
    required this.name,
    required this.avatar,
    required this.color,
    this.isKidsProfile = false,
  });

  /// Default profiles
  static List<UserProfile> defaultProfiles = [
    const UserProfile(
      id: 'profile_1',
      name: 'คุณ',
      avatar: '👤',
      color: Color(0xFFE50914),
    ),
    const UserProfile(
      id: 'profile_2',
      name: 'เด็กๆ',
      avatar: '🧒',
      color: Color(0xFF2196F3),
      isKidsProfile: true,
    ),
    const UserProfile(
      id: 'profile_3',
      name: 'แฟน',
      avatar: '💕',
      color: Color(0xFFE91E63),
    ),
    const UserProfile(
      id: 'profile_4',
      name: 'ครอบครัว',
      avatar: '👨‍👩‍👧‍👦',
      color: Color(0xFF4CAF50),
    ),
  ];
}
