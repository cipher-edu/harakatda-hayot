import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/progress_ring.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _workoutStarted = false;
  int _steps = 7420;
  int _calories = 380;
  int _activeMin = 42;
  double _goal = 0.72;

  void _showWorkoutDetail(String title, String duration, String cal, IconData icon, Color color) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 20),
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle),
            child: Icon(icon, size: 40, color: color),
          ),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.onSurface)),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            _InfoChip(icon: Icons.timer_outlined, label: duration),
            const SizedBox(width: 12),
            _InfoChip(icon: Icons.local_fire_department_rounded, label: cal),
            const SizedBox(width: 12),
            _InfoChip(icon: Icons.monetization_on_rounded, label: '+30 coin'),
          ]),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(12)),
            child: Column(children: [
              _DetailRow('Daraja', 'O\'rta'),
              const Divider(height: 16, color: AppColors.divider),
              _DetailRow('Mashq soni', '12 ta harakat'),
              const Divider(height: 16, color: AppColors.divider),
              _DetailRow('Kerakli jihozlar', 'Yo\'q'),
            ]),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() { _workoutStarted = true; _calories += 50; _activeMin += 5; _goal = (_goal + 0.05).clamp(0, 1); });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Row(children: [const Icon(Icons.fitness_center_rounded, color: Colors.black), const SizedBox(width: 8), Text('$title boshlandi! 💪')]),
                backgroundColor: AppColors.primary,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ));
            },
            child: const Text('Boshlash'),
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: AppColors.surface,
            title: Row(children: [
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Salom, Oybek 👋', style: TextStyle(fontSize: 13, color: AppColors.onSurfaceMuted)),
                Text('Bugun ham faol bo\'ling!', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
              ]),
            ]),
            actions: [
              if (_workoutStarted)
                Container(
                  margin: const EdgeInsets.only(right: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                  child: Row(children: [
                    Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    const Text('Faol', style: TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
                  ]),
                ),
              Stack(children: [
                IconButton(icon: const Icon(Icons.notifications_outlined, color: AppColors.onSurface), onPressed: () => _showNotifications()),
                Positioned(right: 8, top: 8, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle))),
              ]),
              const SizedBox(width: 8),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _ActivityCard(steps: _steps, calories: _calories, activeMin: _activeMin, goal: _goal),
                const SizedBox(height: 16),
                _QuickStats(steps: _steps, calories: _calories),
                const SizedBox(height: 20),

                // Bugungi mashqlar
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('Bugungi mashqlar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                  TextButton(onPressed: () {}, child: const Text('Hammasi', style: TextStyle(color: AppColors.primary, fontSize: 13))),
                ]),
                const SizedBox(height: 12),
                _WorkoutCard(title: 'Core Workout', subtitle: '20 daqiqa  •  180 kal  •  +30 coin', icon: Icons.self_improvement_rounded, color: AppColors.primary, tag: 'Tavsiya', onTap: () => _showWorkoutDetail('Core Workout', '20 daqiqa', '180 kal', Icons.self_improvement_rounded, AppColors.primary)),
                const SizedBox(height: 10),
                _WorkoutCard(title: 'Yoga Stretching', subtitle: '30 daqiqa  •  120 kal  •  +25 coin', icon: Icons.accessibility_new_rounded, color: const Color(0xFF818CF8), tag: 'Yangi', onTap: () => _showWorkoutDetail('Yoga Stretching', '30 daqiqa', '120 kal', Icons.accessibility_new_rounded, const Color(0xFF818CF8))),
                const SizedBox(height: 10),
                _WorkoutCard(title: 'Yugurish Intervali', subtitle: '45 daqiqa  •  320 kal  •  +50 coin', icon: Icons.directions_run_rounded, color: AppColors.warning, tag: 'Mashhur', onTap: () => _showWorkoutDetail('Yugurish Intervali', '45 daqiqa', '320 kal', Icons.directions_run_rounded, AppColors.warning)),
                const SizedBox(height: 20),

                // Motivatsiya banner
                _MotivationBanner(),
                const SizedBox(height: 20),

                // Haftalik
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const Text('Haftalik faollik', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
                  Text('5/7 kun ✅', style: TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w600)),
                ]),
                const SizedBox(height: 12),
                _WeeklyGoal(),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  void _showNotifications() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBg,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Column(mainAxisSize: MainAxisSize.min, children: [
        Container(margin: const EdgeInsets.symmetric(vertical: 12), width: 40, height: 4,
            decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2))),
        const Padding(padding: EdgeInsets.all(16), child: Text('Bildirishnomalar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface))),
        _NotifItem(icon: Icons.fitness_center_rounded, color: AppColors.primary, title: 'Mashq vaqti!', subtitle: 'Bugun hali Core Workout qilinmadi', time: '10 min oldin'),
        _NotifItem(icon: Icons.monetization_on_rounded, color: AppColors.gold, title: '+50 UniCoin', subtitle: 'Yoga Stretching uchun mukofot', time: '2 soat oldin'),
        _NotifItem(icon: Icons.emoji_events_rounded, color: const Color(0xFF818CF8), title: 'Yangi yutuq!', subtitle: '7 kun ketma-ket mashq qildingiz', time: 'Kecha'),
        const SizedBox(height: 20),
      ]),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(20)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 13, color: AppColors.onSurfaceMuted),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.onSurface, fontWeight: FontWeight.w500)),
      ]),
    );
  }
}

Widget _DetailRow(String label, String value) {
  return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    Text(label, style: const TextStyle(fontSize: 13, color: AppColors.onSurfaceMuted)),
    Text(value, style: const TextStyle(fontSize: 13, color: AppColors.onSurface, fontWeight: FontWeight.w600)),
  ]);
}

class _NotifItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title, subtitle, time;
  const _NotifItem({required this.icon, required this.color, required this.title, required this.subtitle, required this.time});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, size: 20, color: color),
      ),
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.onSurface)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
      trailing: Text(time, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceMuted)),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final int steps, calories, activeMin;
  final double goal;
  const _ActivityCard({required this.steps, required this.calories, required this.activeMin, required this.goal});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1A3A1A), Color(0xFF0D2010)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.25)),
      ),
      child: Row(children: [
        ProgressRing(
          progress: goal,
          size: 115,
          strokeWidth: 11,
          center: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('${(goal * 100).toInt()}%', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.onSurface)),
            const Text('maqsad', style: TextStyle(fontSize: 10, color: AppColors.onSurfaceMuted)),
          ]),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Bugungi natija', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.onSurface)),
            const SizedBox(height: 14),
            _StatRow(icon: Icons.directions_walk_rounded, color: AppColors.primary, label: '$steps qadam'),
            const SizedBox(height: 8),
            _StatRow(icon: Icons.local_fire_department_rounded, color: AppColors.warning, label: '$calories kaloriya'),
            const SizedBox(height: 8),
            _StatRow(icon: Icons.timer_outlined, color: AppColors.accent, label: '$activeMin daqiqa faol'),
          ]),
        ),
      ]),
    );
  }
}

class _StatRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  const _StatRow({required this.icon, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon, size: 16, color: color),
      const SizedBox(width: 8),
      Text(label, style: const TextStyle(fontSize: 13, color: AppColors.onSurface, fontWeight: FontWeight.w500)),
    ]);
  }
}

class _QuickStats extends StatelessWidget {
  final int steps, calories;
  const _QuickStats({required this.steps, required this.calories});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(child: _StatCard(label: 'Qadam', value: '$steps', target: '10,000', icon: Icons.directions_walk_rounded, color: AppColors.primary, progress: steps / 10000)),
      const SizedBox(width: 10),
      Expanded(child: _StatCard(label: 'Kaloriya', value: '$calories', target: '500', icon: Icons.local_fire_department_rounded, color: AppColors.warning, progress: calories / 500)),
      const SizedBox(width: 10),
      Expanded(child: _StatCard(label: 'UniCoin', value: '1,240', target: '', icon: Icons.monetization_on_rounded, color: AppColors.gold, progress: 1.0)),
    ]);
  }
}

class _StatCard extends StatelessWidget {
  final String label, value, target;
  final IconData icon;
  final Color color;
  final double progress;
  const _StatCard({required this.label, required this.value, required this.target, required this.icon, required this.color, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.cardBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.divider)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
        Text(label, style: const TextStyle(fontSize: 10, color: AppColors.onSurfaceMuted)),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(value: progress.clamp(0.0, 1.0), backgroundColor: AppColors.divider, valueColor: AlwaysStoppedAnimation<Color>(color), minHeight: 4),
        ),
      ]),
    );
  }
}

class _WorkoutCard extends StatelessWidget {
  final String title, subtitle, tag;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _WorkoutCard({required this.title, required this.subtitle, required this.icon, required this.color, required this.tag, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.cardBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.divider)),
        child: Row(children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.onSurface)),
            const SizedBox(height: 3),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
          ])),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
            child: Text(tag, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(width: 8),
          Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.onSurfaceMuted),
        ]),
      ),
    );
  }
}

class _MotivationBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.accent.withOpacity(0.2), AppColors.primary.withOpacity(0.15)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.accent.withOpacity(0.3)),
      ),
      child: Row(children: [
        const Text('🔥', style: TextStyle(fontSize: 32)),
        const SizedBox(width: 14),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('7 kunlik seriya!', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
          Text('Bugun ham mashq qilib, rekordingizni saqlang!', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted, height: 1.4)),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
          child: const Text('Boshlash', style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.w700)),
        ),
      ]),
    );
  }
}

class _WeeklyGoal extends StatelessWidget {
  final List<_DayData> days = const [
    _DayData('Du', 0.9, true),
    _DayData('Se', 0.6, true),
    _DayData('Ch', 1.0, true),
    _DayData('Pa', 0.4, true),
    _DayData('Ju', 0.72, true),
    _DayData('Sh', 0.0, false),
    _DayData('Ya', 0.0, false),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.cardBg, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.divider)),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, crossAxisAlignment: CrossAxisAlignment.end, children: days.map((d) => _DayBar(data: d)).toList()),
    );
  }
}

class _DayData {
  final String label;
  final double progress;
  final bool done;
  const _DayData(this.label, this.progress, this.done);
}

class _DayBar extends StatelessWidget {
  final _DayData data;
  const _DayBar({required this.data});

  @override
  Widget build(BuildContext context) {
    const maxH = 56.0;
    final isToday = data.label == 'Ju';
    final color = data.progress >= 1.0 ? AppColors.primary : (isToday ? AppColors.accent : AppColors.primary.withOpacity(0.5));
    return Column(children: [
      if (data.progress >= 1.0) const Text('✅', style: TextStyle(fontSize: 10)),
      if (data.progress < 1.0) const SizedBox(height: 14),
      Container(
        width: 30, height: maxH,
        decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(8)),
        alignment: Alignment.bottomCenter,
        child: data.progress == 0 ? null : Container(
          width: 30,
          height: (maxH * data.progress).clamp(4, maxH),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isToday ? [BoxShadow(color: color.withOpacity(0.4), blurRadius: 8)] : null,
          ),
        ),
      ),
      const SizedBox(height: 6),
      Text(data.label, style: TextStyle(fontSize: 11, color: isToday ? AppColors.primary : AppColors.onSurfaceMuted, fontWeight: isToday ? FontWeight.w700 : FontWeight.normal)),
    ]);
  }
}
