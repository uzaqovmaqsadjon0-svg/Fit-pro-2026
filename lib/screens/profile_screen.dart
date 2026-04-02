import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../fitness_provider.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FitnessProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with gradient
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: isDark
                ? const Color(0xFF1E1E1E)
                : Colors.orange.shade500,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? [
                            const Color(0xFF2C2C2C),
                            const Color(0xFF1E1E1E),
                          ]
                        : [
                            Colors.orange.shade400,
                            Colors.orange.shade600,
                          ],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDark ? Colors.orange : Colors.white,
                            width: 3,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: isDark
                              ? Colors.orange.shade900
                              : Colors.white,
                          child: CircleAvatar(
                            radius: 40,
                            backgroundColor: isDark
                                ? Colors.orange.shade800
                                : Colors.orange.shade100,
                            child: const Text(
                              '👤',
                              style: TextStyle(fontSize: 50),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        provider.userName,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: (isDark ? Colors.orange : Colors.white)
                              .withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Premium a\'zo',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark ? Colors.white : Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Stats cards
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildMiniStatCard(
                      'Mashg\'ulotlar',
                      '${provider.totalWorkouts}',
                      Icons.fitness_center,
                      Colors.orange,
                      isDark,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMiniStatCard(
                      'Kaloriyalar',
                      '${provider.weeklyCalories}',
                      Icons.local_fire_department,
                      Colors.red,
                      isDark,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Menu items
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),
                _buildSectionTitle('Sozlamalar', isDark),
                _buildMenuItem(
                  icon: Icons.person_outline_rounded,
                  title: 'Profilni tahrirlash',
                  subtitle: 'Ism, email, parol',
                  color: Colors.blue,
                  onTap: () => _showEditProfileDialog(provider),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  icon: Icons.notifications_active_rounded,
                  title: 'Bildirishnomalar',
                  subtitle: _notificationsEnabled ? 'Yoqilgan' : 'O\'chirilgan',
                  color: Colors.purple,
                  trailing: Switch(
                    value: _notificationsEnabled,
                    activeTrackColor: Colors.purple.shade200,
                    thumbColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.purple;
                      }
                      return Colors.grey;
                    }),
                    onChanged: (value) {
                      HapticFeedback.lightImpact();
                      setState(() => _notificationsEnabled = value);
                    },
                  ),
                  onTap: () {},
                  isDark: isDark,
                ),
                _buildMenuItem(
                  icon: Icons.dark_mode_rounded,
                  title: 'Tungi rejim',
                  subtitle: provider.isDarkMode ? 'Yoqilgan' : 'O\'chirilgan',
                  color: Colors.indigo,
                  trailing: Switch(
                    value: provider.isDarkMode,
                    activeTrackColor: Colors.indigo.shade200,
                    thumbColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.indigo;
                      }
                      return Colors.grey;
                    }),
                    onChanged: (value) {
                      HapticFeedback.lightImpact();
                      provider.setDarkMode(value);
                    },
                  ),
                  onTap: () {},
                  isDark: isDark,
                ),
                _buildMenuItem(
                  icon: Icons.flag_rounded,
                  title: 'Maqsadlar',
                  subtitle: 'Kunlik kaloriya rejasi',
                  color: Colors.orange,
                  onTap: () => _showGoalsDialog(),
                  isDark: isDark,
                ),
                const SizedBox(height: 8),
                _buildSectionTitle('Qo\'shimcha', isDark),
                _buildMenuItem(
                  icon: Icons.info_outline_rounded,
                  title: 'Ilova haqida',
                  subtitle: 'Versiya 1.0.0',
                  color: Colors.teal,
                  onTap: () => _showAboutDialog(),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  icon: Icons.help_outline_rounded,
                  title: 'Yordam',
                  subtitle: 'Savollar va javoblar',
                  color: Colors.indigo,
                  onTap: () => _showHelpDialog(),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  icon: Icons.share_rounded,
                  title: 'Do\'stlarga ulashish',
                  subtitle: 'FitPro\'ni tavsiya qiling',
                  color: Colors.amber,
                  onTap: () => _showShareDialog(),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  icon: Icons.restore_rounded,
                  title: 'Tarixni tozalash',
                  subtitle: 'Barcha ma\'lumotlarni o\'chirish',
                  color: Colors.red,
                  onTap: () => _showClearDataDialog(provider),
                  isDark: isDark,
                ),
                const SizedBox(height: 24),
                // Logout button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: () => _showLogoutDialog(),
                    icon: const Icon(Icons.logout_rounded, color: Colors.red),
                    label: const Text(
                      'Chiqish',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.red,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.red, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? color.withOpacity(0.2) : color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? color.withOpacity(0.4) : color.withOpacity(0.3),
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, top: 8, bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.grey.shade500 : Colors.grey.shade500,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    VoidCallback? onTap,
    Widget? trailing,
    required bool isDark,
  }) {
    return Card(
      elevation: 0,
      color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isDark ? Colors.white10 : Colors.grey.shade200,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isDark ? color.withOpacity(0.2) : color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: isDark ? Colors.white : const Color(0xFF333333),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: isDark ? Colors.grey.shade400 : Colors.grey.shade500,
            fontSize: 13,
          ),
        ),
        trailing: trailing ??
            Icon(
              Icons.chevron_right,
              color: isDark ? Colors.grey.shade600 : Colors.grey.shade400,
            ),
      ),
    );
  }

  void _showEditProfileDialog(FitnessProvider provider) {
    final nameController = TextEditingController(text: provider.userName);
    final emailController = TextEditingController(text: provider.userEmail);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Profilni tahrirlash'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Ism',
                hintText: 'Ismingizni kiriting',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'Email manzilingiz',
              ),
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: () async {
              await provider.updateProfile(
                name: nameController.text,
                email: emailController.text,
              );
              Navigator.pop(context);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Profil muvaffaqiyatli yangilandi! ✅'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Saqlash'),
          ),
        ],
      ),
    );
  }

  void _showGoalsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Maqsadlaringiz'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildGoalOption('Vazn yo\'qotish', Icons.trending_down),
            _buildGoalOption('Mushak oshirish', Icons.fitness_center),
            _buildGoalOption('Saqlab qolish', Icons.balance),
            _buildGoalOption('Chidamlilik', Icons.directions_run),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalOption(String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title maqsadi tanlandi! ✅'),
            backgroundColor: Colors.green,
          ),
        );
      },
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('FitPro haqida'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🏋️', style: TextStyle(fontSize: 50)),
            const SizedBox(height: 16),
            const Text(
              'FitPro - Sog\'lom hayot tarzi uchun',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Versiya: 1.0.0',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 16),
            const Text(
              'FitPro sizning shaxsiy fitness yordamchingiz. Har kuni mashqlarni bajaring va sog\'lom bo\'ling!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Yopish'),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Yordam'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHelpItem(
                'Qanday boshlash kerak?',
                'Bosh sahifadan mashg\'ulotni tanlang va "Boshlash" tugmasini bosing.',
              ),
              _buildHelpItem(
                'Kaloriyalar qanday hisoblanadi?',
                'Har bir mashg\'ulotni yakunlaganingizda kaloriyalar avtomatik hisoblanadi.',
              ),
              _buildHelpItem(
                'Tungi rejim qanday ishlaydi?',
                'Profil sahifasida "Tungi rejim" tugmasini yoqing/o\'chiring.',
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Tushunarli'),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpItem(String question, String answer) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            answer,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  void _showShareDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Do\'stlarga ulashish'),
        content: const Text(
          'FitPro ilovasini do\'stlaringizga tavsiya qiling va birga sog\'lom bo\'ling!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Ulashish oynasi ochildi! 📤'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.share),
            label: const Text('Ulashish'),
          ),
        ],
      ),
    );
  }

  void _showClearDataDialog(FitnessProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.red),
            SizedBox(width: 8),
            Text('Ma\'lumotlarni tozalash'),
          ],
        ),
        content: const Text(
          'Barcha ma\'lumotlar (kaloriyalar, mashg\'ulotlar) o\'chiriladi. Davom etasizmi?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: () async {
              await provider.resetData();
              Navigator.pop(context);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Barcha ma\'lumotlar o\'chirildi! 🗑️'),
                    backgroundColor: Colors.orange,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Ha, o\'chirish'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.logout, color: Colors.red),
            SizedBox(width: 8),
            Text('Chiqish'),
          ],
        ),
        content: const Text('Haqiqatan ham ilovadan chiqmoqchimisiz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);

              // Reset provider data
              if (mounted) {
                await context.read<FitnessProvider>().resetData();
              }

              // Navigate to login
              if (mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Chiqish amalga oshirildi! 👋'),
                    backgroundColor: Colors.orange,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Chiqish'),
          ),
        ],
      ),
    );
  }
}
