import 'package:flutter/material.dart';
import '../services/app_state.dart';
import 'profile_selection_page.dart';
import 'login_page.dart';

/// หน้าตั้งค่า - Settings Page
/// สำหรับแก้ไขโปรไฟล์ผู้ใช้ ตั้งค่าแอป และจัดการบัญชี
class SettingsPage extends StatefulWidget {
  final UserProfile profile;

  const SettingsPage({super.key, required this.profile});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late TextEditingController _nameController;
  late String _selectedAvatar;
  bool _hasChanges = false;

  // รายการ Avatar ให้เลือก
  final List<String> _avatarOptions = [
    '😊',
    '😎',
    '🤩',
    '😍',
    '🥳',
    '😇',
    '🤗',
    '😏',
    '👨',
    '👩',
    '👧',
    '👦',
    '🧑',
    '👴',
    '👵',
    '🧔',
    '🎬',
    '🍿',
    '⭐',
    '💕',
    '🧒',
    '🎭',
    '🎪',
    '🎨',
    '🦁',
    '🐱',
    '🐶',
    '🦊',
    '🐰',
    '🐻',
    '🐼',
    '🦄',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.profile.name);
    _selectedAvatar = widget.profile.avatar;

    _nameController.addListener(() {
      setState(() => _hasChanges = true);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    if (_nameController.text.isNotEmpty) {
      setState(() {
        widget.profile.name = _nameController.text;
        widget.profile.avatar = _selectedAvatar;
        _hasChanges = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 12),
              Text('บันทึกการเปลี่ยนแปลงแล้ว'),
            ],
          ),
          backgroundColor: Colors.green[700],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'ตั้งค่า',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          if (_hasChanges)
            TextButton(
              onPressed: _saveChanges,
              child: const Text(
                'บันทึก',
                style: TextStyle(
                  color: Color(0xFFE50914),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ส่วนแก้ไขโปรไฟล์
            _buildSectionTitle('แก้ไขโปรไฟล์'),
            const SizedBox(height: 16),

            // Avatar ปัจจุบัน
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: widget.profile.color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: widget.profile.color, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: widget.profile.color.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        _selectedAvatar,
                        style: const TextStyle(fontSize: 50),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'แตะเพื่อเปลี่ยนรูปโปรไฟล์',
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // เลือก Avatar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'เลือกรูปโปรไฟล์',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 8,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                        ),
                    itemCount: _avatarOptions.length,
                    itemBuilder: (context, index) {
                      final emoji = _avatarOptions[index];
                      final isSelected = emoji == _selectedAvatar;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedAvatar = emoji;
                            _hasChanges = true;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? widget.profile.color.withOpacity(0.3)
                                : Colors.grey[800],
                            borderRadius: BorderRadius.circular(10),
                            border: isSelected
                                ? Border.all(
                                    color: widget.profile.color,
                                    width: 2,
                                  )
                                : null,
                          ),
                          child: Center(
                            child: Text(
                              emoji,
                              style: const TextStyle(fontSize: 22),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ชื่อโปรไฟล์
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ชื่อโปรไฟล์',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _nameController,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    decoration: InputDecoration(
                      hintText: 'ใส่ชื่อของคุณ',
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      filled: true,
                      fillColor: Colors.grey[850],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: widget.profile.color),
                      ),
                      prefixIcon: Icon(Icons.person, color: Colors.grey[500]),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ส่วนตั้งค่าทั่วไป
            _buildSectionTitle('ทั่วไป'),
            const SizedBox(height: 16),
            _buildSettingItem(
              icon: Icons.notifications_outlined,
              iconColor: Colors.orange,
              title: 'การแจ้งเตือน',
              subtitle: 'เปิดอยู่',
              onTap: () => _showSnack('🔔 การแจ้งเตือน'),
            ),
            _buildSettingItem(
              icon: Icons.language,
              iconColor: Colors.blue,
              title: 'ภาษา',
              subtitle: 'ไทย',
              onTap: () => _showSnack('🌐 เปลี่ยนภาษา'),
            ),
            _buildSettingItem(
              icon: Icons.dark_mode,
              iconColor: Colors.purple,
              title: 'ธีม',
              subtitle: 'มืด',
              onTap: () => _showSnack('🎨 เปลี่ยนธีม'),
            ),
            const SizedBox(height: 32),

            // ส่วนความเป็นส่วนตัว
            _buildSectionTitle('ความเป็นส่วนตัว'),
            const SizedBox(height: 16),
            _buildSettingItem(
              icon: Icons.lock_outline,
              iconColor: Colors.green,
              title: 'ความเป็นส่วนตัว',
              onTap: () => _showSnack('🔒 ความเป็นส่วนตัว'),
            ),
            _buildSettingItem(
              icon: Icons.history,
              iconColor: Colors.teal,
              title: 'ล้างประวัติการรับชม',
              onTap: () => _showClearHistoryDialog(),
            ),
            const SizedBox(height: 32),

            // ส่วนเกี่ยวกับ
            _buildSectionTitle('เกี่ยวกับ'),
            const SizedBox(height: 16),
            _buildSettingItem(
              icon: Icons.info_outline,
              iconColor: Colors.grey,
              title: 'เกี่ยวกับแอป',
              subtitle: 'เวอร์ชัน 1.0.0',
              onTap: () => _showAboutDialog(),
            ),
            _buildSettingItem(
              icon: Icons.help_outline,
              iconColor: Colors.cyan,
              title: 'ศูนย์ช่วยเหลือ',
              onTap: () => _showSnack('❓ ศูนย์ช่วยเหลือ'),
            ),
            const SizedBox(height: 32),

            // ปุ่มออกจากระบบ
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _showLogoutDialog,
                icon: const Icon(Icons.logout, size: 20),
                label: const Text('ออกจากระบบ'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red[400],
                  side: BorderSide(color: Colors.red[400]!),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Colors.grey[500],
        letterSpacing: 1,
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontSize: 15)),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: Colors.grey[500]),
              )
            : null,
        trailing: Icon(Icons.chevron_right, color: Colors.grey[600]),
        onTap: onTap,
      ),
    );
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _showClearHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('ล้างประวัติการรับชม'),
        content: const Text('คุณต้องการล้างประวัติการรับชมทั้งหมดใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('ยกเลิก', style: TextStyle(color: Colors.grey[400])),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnack('🗑️ ล้างประวัติเรียบร้อยแล้ว');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE50914),
            ),
            child: const Text('ล้าง'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
            const SizedBox(height: 4),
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

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('ออกจากระบบ'),
        content: const Text('คุณต้องการออกจากระบบใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('ยกเลิก', style: TextStyle(color: Colors.grey[400])),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const LoginPage()),
              (route) => false,
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE50914),
            ),
            child: const Text('ออกจากระบบ'),
          ),
        ],
      ),
    );
  }
}
