import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';
import 'accessibility_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _username = 'Foydalanuvchi';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _username = prefs.getString('username') ?? 'Foydalanuvchi');
  }

  void _showLanguageDialog(BuildContext ctx) {
    showDialog(context: ctx, builder: (_) => AlertDialog(
      backgroundColor: AppColors.cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text('Tilni tanlang', style: TextStyle(color: AppColors.onSurface)),
      content: Column(mainAxisSize: MainAxisSize.min, children: ['O\'zbek', 'Русский', 'English'].map((l) => ListTile(
        title: Text(l, style: const TextStyle(color: AppColors.onSurface)),
        leading: const Icon(Icons.language_rounded, color: AppColors.primary),
        onTap: () { Navigator.pop(ctx); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$l tanlandi'), backgroundColor: AppColors.primary)); },
      )).toList()),
    ));
  }

  void _showNotifDialog(BuildContext ctx) {
    showDialog(context: ctx, builder: (_) => AlertDialog(
      backgroundColor: AppColors.cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text('Bildirishnomalar', style: TextStyle(color: AppColors.onSurface)),
      content: const Text('Bildirishnomalar yoqilgan. Har kuni ertalab 7:00 da eslatma olasiz.', style: TextStyle(color: AppColors.onSurfaceMuted)),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK', style: TextStyle(color: AppColors.primary)))],
    ));
  }

  void _showCoinHistory(BuildContext ctx) {
    final history = [
      {'date': '2026-05-29', 'desc': 'Yugurishdan coin', 'amount': '+50'},
      {'date': '2026-05-28', 'desc': 'Yoga mashqi', 'amount': '+30'},
      {'date': '2026-05-27', 'desc': 'Do\'kondan xarid', 'amount': '-320'},
      {'date': '2026-05-26', 'desc': 'Core workout', 'amount': '+40'},
      {'date': '2026-05-25', 'desc': 'Kunlik maqsad', 'amount': '+100'},
    ];
    showModalBottomSheet(context: ctx, backgroundColor: AppColors.cardBg, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))), builder: (_) => Column(mainAxisSize: MainAxisSize.min, children: [
      const Padding(padding: EdgeInsets.all(16), child: Text('Coin tarixi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface))),
      ...history.map((h) => ListTile(
        leading: Icon(h['amount']!.startsWith('+') ? Icons.add_circle_outline : Icons.remove_circle_outline, color: h['amount']!.startsWith('+') ? AppColors.primary : AppColors.error),
        title: Text(h['desc']!, style: const TextStyle(color: AppColors.onSurface)),
        subtitle: Text(h['date']!, style: const TextStyle(color: AppColors.onSurfaceMuted, fontSize: 12)),
        trailing: Text(h['amount']!, style: TextStyle(fontWeight: FontWeight.w700, color: h['amount']!.startsWith('+') ? AppColors.primary : AppColors.error)),
      )),
      const SizedBox(height: 20),
    ]));
  }

  void _showAchievements(BuildContext ctx) {
    final achievements = [
      {'icon': '🏃', 'title': 'Birinchi yugurish', 'desc': 'Birinchi marta GPS yugurish', 'done': true},
      {'icon': '🔥', 'title': '7 kun ketma-ket', 'desc': 'Bir hafta to\'xtovsiz mashq', 'done': true},
      {'icon': '💪', 'title': '50 mashq', 'desc': 'Jami 50 ta mashq', 'done': false},
      {'icon': '🥇', 'title': 'Champion', 'desc': '1000 coin to\'plash', 'done': false},
    ];
    showModalBottomSheet(context: ctx, backgroundColor: AppColors.cardBg, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))), isScrollControlled: true, builder: (_) => DraggableScrollableSheet(initialChildSize: 0.5, minChildSize: 0.3, maxChildSize: 0.8, expand: false, builder: (_, sc) => ListView(controller: sc, padding: const EdgeInsets.all(16), children: [
      const Text('Yutuqlarim', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface), textAlign: TextAlign.center),
      const SizedBox(height: 16),
      ...achievements.map((a) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: (a['done'] as bool) ? AppColors.primary.withOpacity(0.1) : AppColors.surfaceVariant, borderRadius: BorderRadius.circular(12), border: Border.all(color: (a['done'] as bool) ? AppColors.primary.withOpacity(0.3) : AppColors.divider)),
        child: Row(children: [
          Text(a['icon'] as String, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(a['title'] as String, style: TextStyle(fontWeight: FontWeight.w600, color: (a['done'] as bool) ? AppColors.primary : AppColors.onSurface)),
            Text(a['desc'] as String, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
          ])),
          if (a['done'] as bool) const Icon(Icons.check_circle_rounded, color: AppColors.primary),
        ]),
      )),
    ])));
  }

  void _showWorkoutHistory(BuildContext ctx) {
    final history = [
      {'date': '29-May', 'title': 'Core Workout', 'duration': '20 daq', 'cal': '180 kal'},
      {'date': '28-May', 'title': 'Yoga Stretching', 'duration': '30 daq', 'cal': '120 kal'},
      {'date': '27-May', 'title': 'Yugurish', 'duration': '45 daq', 'cal': '320 kal'},
      {'date': '26-May', 'title': 'Plank', 'duration': '10 daq', 'cal': '90 kal'},
    ];
    showModalBottomSheet(context: ctx, backgroundColor: AppColors.cardBg, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))), builder: (_) => Column(mainAxisSize: MainAxisSize.min, children: [
      const Padding(padding: EdgeInsets.all(16), child: Text('Mashq tarixi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface))),
      ...history.map((h) => ListTile(
        leading: Container(width: 42, height: 42, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.15), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.fitness_center_rounded, color: AppColors.primary, size: 20)),
        title: Text(h['title']!, style: const TextStyle(color: AppColors.onSurface, fontWeight: FontWeight.w500)),
        subtitle: Text('${h["date"]} • ${h["duration"]}', style: const TextStyle(color: AppColors.onSurfaceMuted, fontSize: 12)),
        trailing: Text(h['cal']!, style: const TextStyle(color: AppColors.warning, fontWeight: FontWeight.w600)),
      )),
      const SizedBox(height: 20),
    ]));
  }

  void _showHelp(BuildContext ctx) {
    showDialog(context: ctx, builder: (_) => AlertDialog(
      backgroundColor: AppColors.cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text('Yordam', style: TextStyle(color: AppColors.onSurface)),
      content: const Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('📧 Email: support@unisport.uz', style: TextStyle(color: AppColors.onSurface)),
        SizedBox(height: 8),
        Text('📞 Tel: +998 71 200-00-00', style: TextStyle(color: AppColors.onSurface)),
        SizedBox(height: 8),
        Text('🌐 unisport.uz', style: TextStyle(color: AppColors.accent)),
      ]),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Yopish', style: TextStyle(color: AppColors.primary)))],
    ));
  }

  void _showAbout(BuildContext ctx) {
    showAboutDialog(context: ctx, applicationName: 'UniSport', applicationVersion: '1.0.0', applicationLegalese: '© 2026 uz.nsuni.ijtimoiy\nBarcha huquqlar himoyalangan.');
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Chiqish', style: TextStyle(color: AppColors.onSurface)),
        content: const Text('Hisobdan chiqmoqchimisiz?', style: TextStyle(color: AppColors.onSurfaceMuted)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Bekor', style: TextStyle(color: AppColors.onSurfaceMuted))),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              minimumSize: Size.zero,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: const Text('Chiqish'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('logged_in', false);
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (_) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Profil'),
        actions: [
          IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _ProfileHeader(username: _username),
            const SizedBox(height: 8),
            _CoinCard(),
            const SizedBox(height: 8),
            _MenuSection(
              title: 'Sozlamalar',
              items: [
                _MenuItem(icon: Icons.accessibility_new_rounded, label: 'Qulaylik sozlamalari', color: AppColors.accent, onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const AccessibilityScreen()));
                }),
                _MenuItem(icon: Icons.language_rounded, label: 'Til', color: AppColors.primary, subtitle: 'O\'zbek', onTap: () {
                  _showLanguageDialog(context);
                }),
                _MenuItem(icon: Icons.notifications_outlined, label: 'Bildirishnomalar', color: AppColors.warning, onTap: () {
                  _showNotifDialog(context);
                }),
              ],
            ),
            const SizedBox(height: 8),
            _MenuSection(
              title: 'Faollik',
              items: [
                _MenuItem(icon: Icons.monetization_on_rounded, label: 'Coin tarixi', color: AppColors.gold, onTap: () {
                  _showCoinHistory(context);
                }),
                _MenuItem(icon: Icons.emoji_events_rounded, label: 'Yutuqlarim', color: Color(0xFF818CF8), onTap: () {
                  _showAchievements(context);
                }),
                _MenuItem(icon: Icons.history_rounded, label: 'Mashq tarixi', color: AppColors.accent, onTap: () {
                  _showWorkoutHistory(context);
                }),
              ],
            ),
            const SizedBox(height: 8),
            _MenuSection(
              title: 'Qo\'llab-quvvatlash',
              items: [
                _MenuItem(icon: Icons.help_outline_rounded, label: 'Yordam', color: AppColors.onSurfaceMuted, onTap: () {
                  _showHelp(context);
                }),
                _MenuItem(icon: Icons.info_outline_rounded, label: 'Ilova haqida', color: AppColors.onSurfaceMuted, onTap: () {
                  _showAbout(context);
                }),
              ],
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: OutlinedButton(
                onPressed: _logout,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  side: const BorderSide(color: AppColors.error),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  foregroundColor: AppColors.error,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded, size: 20),
                    SizedBox(width: 8),
                    Text('Chiqish', style: TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final String username;
  const _ProfileHeader({required this.username});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      color: AppColors.surface,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [AppColors.primary, AppColors.accent]),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    username.isNotEmpty ? username[0].toUpperCase() : 'U',
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Colors.black),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.surface, width: 2),
                  ),
                  child: const Icon(Icons.check, size: 14, color: Colors.black),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(username, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
          const SizedBox(height: 4),
          const Text('uz.nsuni.ijtimoiy', style: TextStyle(fontSize: 13, color: AppColors.onSurfaceMuted)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _HeaderStat(value: '47', label: 'Mashq'),
              Container(width: 1, height: 36, color: AppColors.divider),
              _HeaderStat(value: '1,240', label: 'UniCoin'),
              Container(width: 1, height: 36, color: AppColors.divider),
              _HeaderStat(value: '12', label: 'Yutug\''),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderStat extends StatelessWidget {
  final String value;
  final String label;
  const _HeaderStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
      ],
    );
  }
}

class _CoinCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.gold.withOpacity(0.2), AppColors.warning.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.monetization_on_rounded, size: 40, color: AppColors.gold),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('UniCoin balansi', style: TextStyle(fontSize: 13, color: AppColors.onSurfaceMuted)),
                const Text('1,240 coin', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.gold)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: Colors.black,
              minimumSize: const Size(80, 36),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Sarflash', style: TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  final String title;
  final List<_MenuItem> items;

  const _MenuSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.onSurfaceMuted)),
        ),
        Material(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(0),
          child: Column(
            children: items.asMap().entries.map((e) {
              final isLast = e.key == items.length - 1;
              return Column(
                children: [
                  e.value,
                  if (!isLast) const Divider(height: 1, indent: 56, color: AppColors.divider),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final String? subtitle;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.color,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: color),
      ),
      title: Text(label, style: const TextStyle(fontSize: 15, color: AppColors.onSurface)),
      subtitle: subtitle != null ? Text(subtitle!, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)) : null,
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.onSurfaceMuted),
    );
  }
}
