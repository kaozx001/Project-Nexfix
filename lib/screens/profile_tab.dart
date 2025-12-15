import 'package:flutter/material.dart';
import '../services/app_state.dart';
import '../widgets/common_widgets.dart';
import 'profile_selection_page.dart';
import 'settings_page.dart';

/// หน้าโปรไฟล์ - Profile Tab
/// แสดงข้อมูลโปรไฟล์ผู้ใช้ สถิติ และเมนูต่างๆ
class ProfileTab extends StatefulWidget {
  final UserProfile profile;

  const ProfileTab({super.key, required this.profile});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    final favoriteCount = AppState.favoriteMovieIds.length;

    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            backgroundColor: Colors.black,
            elevation: 0,
            pinned: true,
            title: const Text(
              'โปรไฟล์',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          SettingsPage(profile: widget.profile),
                    ),
                  ).then((_) => setState(() {})); // Refresh after settings
                },
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Profile Header Card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          widget.profile.color.withOpacity(0.25),
                          Colors.grey[900]!,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: widget.profile.color.withOpacity(0.3),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Avatar
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    SettingsPage(profile: widget.profile),
                              ),
                            ).then((_) => setState(() {}));
                          },
                          child: Stack(
                            children: [
                              Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: widget.profile.color.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: widget.profile.color,
                                    width: 3,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: widget.profile.color.withOpacity(
                                        0.3,
                                      ),
                                      blurRadius: 20,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    widget.profile.avatar,
                                    style: const TextStyle(fontSize: 50),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: widget.profile.color,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.edit,
                                    size: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Name
                        Text(
                          widget.profile.name,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFE50914), Color(0xFFB20710)],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star, size: 14, color: Colors.white),
                              SizedBox(width: 4),
                              Text(
                                'Premium Member',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Change Profile Button
                        OutlinedButton.icon(
                          onPressed: () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ProfileSelectionPage(),
                            ),
                          ),
                          icon: const Icon(Icons.swap_horiz, size: 18),
                          label: const Text('เปลี่ยนโปรไฟล์'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: BorderSide(color: Colors.grey[600]!),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Stats Row
                  Row(
                    children: [
                      Expanded(
                        child: StatsCard(
                          value: '$favoriteCount',
                          label: 'รายการโปรด',
                          icon: Icons.favorite,
                          color: const Color(0xFFE50914),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: StatsCard(
                          value: '12',
                          label: 'รีวิวแล้ว',
                          icon: Icons.rate_review,
                          color: Colors.amber,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: StatsCard(
                          value: '28',
                          label: 'ชั่วโมงดู',
                          icon: Icons.access_time,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Section: Account
                  _buildSectionTitle('บัญชี'),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        ProfileMenuItem(
                          icon: Icons.person_outline,
                          title: 'แก้ไขโปรไฟล์',
                          subtitle: 'เปลี่ยนชื่อ, รูปโปรไฟล์',
                          iconColor: Colors.blue,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    SettingsPage(profile: widget.profile),
                              ),
                            ).then((_) => setState(() {}));
                          },
                        ),
                        _buildDivider(),
                        ProfileMenuItem(
                          icon: Icons.notifications_outlined,
                          title: 'การแจ้งเตือน',
                          subtitle: 'จัดการการแจ้งเตือน',
                          iconColor: Colors.orange,
                          onTap: () => _showSnack('🔔 การแจ้งเตือนเปิดอยู่'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Section: Content
                  _buildSectionTitle('เนื้อหา'),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        ProfileMenuItem(
                          icon: Icons.download_outlined,
                          title: 'ดาวน์โหลด',
                          subtitle: 'จัดการไฟล์ดาวน์โหลด',
                          iconColor: Colors.purple,
                          onTap: () => _showSnack('📥 ยังไม่มีรายการดาวน์โหลด'),
                        ),
                        _buildDivider(),
                        ProfileMenuItem(
                          icon: Icons.history,
                          title: 'ประวัติการรับชม',
                          subtitle: 'ดูหนังที่ดูไปแล้ว',
                          iconColor: Colors.teal,
                          onTap: () => _showSnack('📺 ประวัติการรับชม'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Section: Support
                  _buildSectionTitle('สนับสนุน'),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        ProfileMenuItem(
                          icon: Icons.help_outline,
                          title: 'ศูนย์ช่วยเหลือ',
                          iconColor: Colors.cyan,
                          onTap: () => _showSnack('❓ ศูนย์ช่วยเหลือ'),
                        ),
                        _buildDivider(),
                        ProfileMenuItem(
                          icon: Icons.info_outline,
                          title: 'เกี่ยวกับแอป',
                          subtitle: 'เวอร์ชัน 1.0.0',
                          iconColor: Colors.grey,
                          onTap: () => _showAboutDialog(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Version
                  Text(
                    'CINEMAVERSE v1.0.0',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Colors.grey[500],
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, color: Colors.grey[800], indent: 56);
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFE50914).withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.movie, color: Color(0xFFE50914)),
            ),
            const SizedBox(width: 12),
            const Text('CINEMAVERSE'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('แอปรีวิวหนัง'),
            const SizedBox(height: 8),
            Text('เวอร์ชัน 1.0.0', style: TextStyle(color: Colors.grey[400])),
            Text(
              'พัฒนาด้วย Flutter',
              style: TextStyle(color: Colors.grey[400]),
            ),
            Text(
              'ข้อมูลหนังจาก TMDb API',
              style: TextStyle(color: Colors.grey[400]),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'ปิด',
              style: TextStyle(color: Color(0xFFE50914)),
            ),
          ),
        ],
      ),
    );
  }
}
