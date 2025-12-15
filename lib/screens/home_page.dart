import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../widgets/common_widgets.dart';
import 'movie_detail_page.dart';
import 'search_page.dart';
import 'my_list_page.dart';
import 'profile_tab.dart';
import 'profile_selection_page.dart';

/// Main Home Page with bottom navigation
class HomePage extends StatefulWidget {
  final UserProfile selectedProfile;

  const HomePage({super.key, required this.selectedProfile});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeTab(profile: widget.selectedProfile),
      const SearchPage(),
      MyListPage(profile: widget.selectedProfile),
      ProfileTab(profile: widget.selectedProfile),
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.home_outlined, Icons.home, 'หน้าแรก'),
                _buildNavItem(1, Icons.search, Icons.search, 'ค้นหา'),
                _buildNavItem(
                  2,
                  Icons.bookmark_border,
                  Icons.bookmark,
                  'รายการ',
                ),
                _buildNavItem(3, Icons.person_outline, Icons.person, 'โปรไฟล์'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    IconData icon,
    IconData activeIcon,
    String label,
  ) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFE50914).withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected ? const Color(0xFFE50914) : Colors.grey[600],
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isSelected ? const Color(0xFFE50914) : Colors.grey[600],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Home Tab with TMDb API integration
class HomeTab extends StatefulWidget {
  final UserProfile profile;
  const HomeTab({super.key, required this.profile});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  List<Movie> _trendingMovies = [];
  List<Movie> _popularMovies = [];
  List<Movie> _topRatedMovies = [];
  List<Movie> _nowPlayingMovies = [];
  bool _isLoading = true;
  int _currentFeaturedIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadMovies();
    _startFeaturedRotation();
  }

  Future<void> _loadMovies() async {
    try {
      final results = await Future.wait([
        MovieService.getTrendingMovies(),
        MovieService.getPopularMovies(),
        MovieService.getTopRatedMovies(),
        MovieService.getNowPlayingMovies(),
      ]);
      if (mounted) {
        setState(() {
          _trendingMovies = results[0];
          _popularMovies = results[1];
          _topRatedMovies = results[2];
          _nowPlayingMovies = results[3];
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _startFeaturedRotation() {
    Future.delayed(const Duration(seconds: 8), () {
      if (mounted && _trendingMovies.isNotEmpty) {
        setState(
          () => _currentFeaturedIndex =
              (_currentFeaturedIndex + 1) % _trendingMovies.length,
        );
        _startFeaturedRotation();
      }
    });
  }

  void _toggleFavorite(Movie movie) {
    setState(() {
      AppState.toggleFavorite(movie.id);
      movie.isFavorite = AppState.isFavorite(movie.id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppState.isFavorite(movie.id)
              ? '❤️ เพิ่มในรายการโปรด'
              : 'ลบออกจากรายการโปรด',
        ),
        backgroundColor: AppState.isFavorite(movie.id)
            ? const Color(0xFFE50914)
            : Colors.grey[800],
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 50,
                height: 50,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE50914).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const CircularProgressIndicator(
                  color: Color(0xFFE50914),
                  strokeWidth: 2,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'กำลังโหลดหนัง...',
                style: TextStyle(color: Colors.grey[500], fontSize: 14),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: RefreshIndicator(
        onRefresh: _loadMovies,
        color: const Color(0xFFE50914),
        child: CustomScrollView(
          slivers: [
            // App Bar
            SliverAppBar(
              floating: true,
              backgroundColor: Colors.black,
              elevation: 0,
              title: Row(
                children: [
                  const Text(
                    'CINEMAVERSE',
                    style: TextStyle(
                      color: Color(0xFFE50914),
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                      letterSpacing: 2,
                    ),
                  ),
                  const Spacer(),
                  // Notification
                  IconButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('🔔 ไม่มีการแจ้งเตือนใหม่'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.notifications_outlined,
                      color: Colors.white,
                    ),
                  ),
                  // Profile avatar
                  GestureDetector(
                    onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfileSelectionPage(),
                      ),
                    ),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: widget.profile.color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: widget.profile.color.withOpacity(0.6),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          widget.profile.avatar,
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Featured Movie
            if (_trendingMovies.isNotEmpty)
              SliverToBoxAdapter(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 600),
                  child: FeaturedBanner(
                    key: ValueKey(_currentFeaturedIndex),
                    movie:
                        _trendingMovies[_currentFeaturedIndex %
                            _trendingMovies.length],
                    onTap: () => _openMovieDetail(
                      _trendingMovies[_currentFeaturedIndex %
                          _trendingMovies.length],
                    ),
                    onFavorite: () => _toggleFavorite(
                      _trendingMovies[_currentFeaturedIndex %
                          _trendingMovies.length],
                    ),
                    isFavorite: AppState.isFavorite(
                      _trendingMovies[_currentFeaturedIndex %
                              _trendingMovies.length]
                          .id,
                    ),
                  ),
                ),
              ),

            // Page Indicator
            if (_trendingMovies.isNotEmpty)
              SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        _trendingMovies.length.clamp(0, 5),
                        (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width:
                              _currentFeaturedIndex % _trendingMovies.length ==
                                  index
                              ? 20
                              : 8,
                          height: 4,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            color:
                                _currentFeaturedIndex %
                                        _trendingMovies.length ==
                                    index
                                ? const Color(0xFFE50914)
                                : Colors.grey[700],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            // Movie Sections
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_trendingMovies.isNotEmpty)
                    _buildMovieSection(
                      '🔥 กำลังเป็นกระแส',
                      'หนังที่กำลังถูกพูดถึง',
                      _trendingMovies,
                    ),
                  if (_nowPlayingMovies.isNotEmpty)
                    _buildMovieSection(
                      '🎬 เข้าฉายใหม่',
                      'หนังที่กำลังฉายในโรง',
                      _nowPlayingMovies,
                    ),
                  if (_topRatedMovies.isNotEmpty)
                    _buildMovieSection(
                      '⭐ คะแนนสูง',
                      'หนังที่ได้รับคะแนนดี',
                      _topRatedMovies,
                    ),
                  if (_popularMovies.isNotEmpty)
                    _buildMovieSection(
                      '💎 ยอดนิยมตลอดกาล',
                      'หนังที่คนดูเยอะที่สุด',
                      _popularMovies,
                    ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMovieSection(String title, String subtitle, List<Movie> movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: title,
          subtitle: subtitle,
          onSeeAll: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('ดูหนังทั้งหมดใน $title'),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        ),
        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemCount: movies.length,
            itemBuilder: (context, index) => MovieCard(
              movie: movies[index],
              onTap: () => _openMovieDetail(movies[index]),
            ),
          ),
        ),
      ],
    );
  }

  void _openMovieDetail(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MovieDetailPage(
          movie: movie,
          profile: widget.profile,
          onFavoriteChanged: (isFavorite) => setState(() {}),
        ),
      ),
    );
  }
}
