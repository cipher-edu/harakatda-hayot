import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ExercisesScreen extends StatefulWidget {
  const ExercisesScreen({super.key});

  @override
  State<ExercisesScreen> createState() => _ExercisesScreenState();
}

class _ExercisesScreenState extends State<ExercisesScreen> {
  int _selectedFilter = 0;
  final List<String> _filters = ['Hammasi', 'Cardio', 'Kuch', 'Yoga', 'Stretching', 'HIIT'];

  final List<Map<String, dynamic>> _exercises = [
    {'title': 'Qorin mushaklari', 'category': 'Kuch', 'duration': '15 daq', 'calories': '120 kal', 'level': 'Boshlang\'ich', 'icon': Icons.fitness_center_rounded, 'color': Color(0xFF4ADE80), 'coin': 20, 'steps': ['Yotib oling', 'Qo\'llarni boshga qo\'ying', 'Ko\'tarilib o\'tiring', '3x15 takrorlash']},
    {'title': 'Squat (Tizza bukish)', 'category': 'Kuch', 'duration': '20 daq', 'calories': '160 kal', 'level': 'O\'rta', 'icon': Icons.sports_gymnastics_rounded, 'color': Color(0xFF58A6FF), 'coin': 30, 'steps': ['To\'g\'ri turing', 'Oyoqlar yelka kenglikda', 'Tizza 90° bukib o\'tiring', '4x12 takrorlash']},
    {'title': 'Yugurish intervali', 'category': 'Cardio', 'duration': '30 daq', 'calories': '280 kal', 'level': 'Yuqori', 'icon': Icons.directions_run_rounded, 'color': Color(0xFFF0883E), 'coin': 50, 'steps': ['5 daq issitish', '1 daq tez yugurish', '1 daq sekin yurish', '10 marta takrorlash']},
    {'title': 'Yoga — Hatha', 'category': 'Yoga', 'duration': '45 daq', 'calories': '130 kal', 'level': 'Boshlang\'ich', 'icon': Icons.self_improvement_rounded, 'color': Color(0xFF818CF8), 'coin': 40, 'steps': ['Nafas mashqlari 5 daq', 'Sun salutation 10x', 'Warrior pose', 'Shavasana 5 daq']},
    {'title': 'Plank chaqiruv', 'category': 'HIIT', 'duration': '10 daq', 'calories': '90 kal', 'level': 'O\'rta', 'icon': Icons.timer_outlined, 'color': Color(0xFFFF6B6B), 'coin': 25, 'steps': ['Plank 30 soniya', 'Dam olish 10 soniya', '6 marta takrorlash', 'Side plank 30 soniya x2']},
    {'title': 'Orqa cho\'zilish', 'category': 'Stretching', 'duration': '20 daq', 'calories': '60 kal', 'level': 'Boshlang\'ich', 'icon': Icons.accessibility_new_rounded, 'color': Color(0xFF4ADE80), 'coin': 15, 'steps': ['Cat-cow 10x', 'Child\'s pose 30 soniya', 'Cobra pose 3x20 soniya', 'Pigeon pose har taraf 30 soniya']},
    {'title': 'Burpee kompleksi', 'category': 'HIIT', 'duration': '25 daq', 'calories': '300 kal', 'level': 'Yuqori', 'icon': Icons.bolt_rounded, 'color': Color(0xFFFFD700), 'coin': 55, 'steps': ['5 ta burpee', '10 ta jumping jack', '5 ta push-up', '3 daqiqa dam olish x5']},
    {'title': 'Velosiped simulyator', 'category': 'Cardio', 'duration': '40 daq', 'calories': '240 kal', 'level': 'O\'rta', 'icon': Icons.pedal_bike_rounded, 'color': Color(0xFF58A6FF), 'coin': 45, 'steps': ['5 daq issitish', '30 daq o\'rtacha sur\'at', '5 daq intensiv', '5 daq sovutish']},
  ];

  void _openExercise(Map<String, dynamic> data) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.75, minChildSize: 0.5, maxChildSize: 0.95, expand: false,
        builder: (_, sc) => ListView(controller: sc, padding: const EdgeInsets.fromLTRB(24, 0, 24, 32), children: [
          Center(child: Container(margin: const EdgeInsets.symmetric(vertical: 12), width: 40, height: 4, decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2)))),
          Icon(data['icon'] as IconData, size: 56, color: data['color'] as Color),
          const SizedBox(height: 12),
          Text(data['title'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.onSurface), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            _ExChip(Icons.timer_outlined, data['duration']),
            const SizedBox(width: 10),
            _ExChip(Icons.local_fire_department_rounded, data['calories']),
            const SizedBox(width: 10),
            _ExChip(Icons.monetization_on_rounded, '+${data["coin"]} coin'),
          ]),
          const SizedBox(height: 20),
          const Text('Qanday bajarish', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
          const SizedBox(height: 12),
          ...(data['steps'] as List<String>).asMap().entries.map((e) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              Container(width: 28, height: 28, decoration: BoxDecoration(color: (data['color'] as Color).withOpacity(0.2), shape: BoxShape.circle),
                  child: Center(child: Text('${e.key + 1}', style: TextStyle(color: data['color'] as Color, fontWeight: FontWeight.w700, fontSize: 13)))),
              const SizedBox(width: 12),
              Expanded(child: Text(e.value, style: const TextStyle(fontSize: 14, color: AppColors.onSurface))),
            ]),
          )),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Row(children: [const Icon(Icons.play_circle_filled_rounded, color: Colors.black), const SizedBox(width: 8), Text('${data["title"]} boshlandi!')]),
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

  List<Map<String, dynamic>> get _filtered {
    if (_selectedFilter == 0) return _exercises;
    final f = _filters[_selectedFilter];
    return _exercises.where((e) => e['category'] == f).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Mashqlar'),
        actions: [
          IconButton(icon: const Icon(Icons.search_rounded), onPressed: () {}),
          IconButton(icon: const Icon(Icons.tune_rounded), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _filters.length,
              itemBuilder: (context, i) => GestureDetector(
                onTap: () => setState(() => _selectedFilter = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: _selectedFilter == i ? AppColors.primary : AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _selectedFilter == i ? AppColors.primary : AppColors.divider,
                    ),
                  ),
                  child: Text(
                    _filters[i],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _selectedFilter == i ? Colors.black : AppColors.onSurface,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
              itemCount: _filtered.length,
              itemBuilder: (context, i) => _ExerciseCard(data: _filtered[i], onTap: () => _openExercise(_filtered[i])),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _ExChip(IconData icon, String label) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
  decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(20)),
  child: Row(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, size: 13, color: AppColors.onSurfaceMuted),
    const SizedBox(width: 4),
    Text(label, style: const TextStyle(fontSize: 12, color: AppColors.onSurface, fontWeight: FontWeight.w500)),
  ]),
);

class _ExerciseCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onTap;
  const _ExerciseCard({required this.data, required this.onTap});

  Color get _levelColor {
    switch (data['level']) {
      case 'Yuqori':
        return AppColors.error;
      case 'O\'rta':
        return AppColors.warning;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: (data['color'] as Color).withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(data['icon'] as IconData, color: data['color'] as Color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['title'], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.onSurface)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _Tag(icon: Icons.timer_outlined, label: data['duration']),
                    const SizedBox(width: 12),
                    _Tag(icon: Icons.local_fire_department_rounded, label: data['calories']),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _levelColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(data['level'], style: TextStyle(fontSize: 10, color: _levelColor, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(height: 12),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.play_arrow_rounded, color: AppColors.primary, size: 20),
              ),
            ],
          ),
        ],
      ),
    ));
  }
}

class _Tag extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Tag({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 13, color: AppColors.onSurfaceMuted),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
      ],
    );
  }
}
