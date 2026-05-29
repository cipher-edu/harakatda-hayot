import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';
import '../widgets/progress_ring.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  int _selectedPeriod = 0;
  final List<String> _periods = ['Bugun', 'Hafta', 'Oy'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Faollik'),
        backgroundColor: AppColors.surface,
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PeriodSelector(
              periods: _periods,
              selected: _selectedPeriod,
              onSelect: (i) => setState(() => _selectedPeriod = i),
            ),
            const SizedBox(height: 24),
            _MainActivityRing(),
            const SizedBox(height: 24),
            _StatsGrid(),
            const SizedBox(height: 24),
            const Text('Kaloriya grafigi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
            const SizedBox(height: 16),
            _CalorieChart(),
            const SizedBox(height: 24),
            const Text('Qadam tarixi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
            const SizedBox(height: 16),
            _StepsHistory(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _PeriodSelector extends StatelessWidget {
  final List<String> periods;
  final int selected;
  final Function(int) onSelect;

  const _PeriodSelector({required this.periods, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: List.generate(
          periods.length,
          (i) => Expanded(
            child: GestureDetector(
              onTap: () => onSelect(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: selected == i ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                ),
                alignment: Alignment.center,
                child: Text(
                  periods[i],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: selected == i ? Colors.black : AppColors.onSurfaceMuted,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MainActivityRing extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              ProgressRing(progress: 0.72, size: 180, strokeWidth: 16, color: AppColors.primary),
              ProgressRing(progress: 0.55, size: 145, strokeWidth: 16, color: AppColors.accent),
              ProgressRing(progress: 0.88, size: 110, strokeWidth: 16, color: AppColors.warning),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Faol', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
                  const Text('42 min', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.onSurface)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _RingLegend(color: AppColors.primary, label: 'Harakat', value: '72%'),
              _RingLegend(color: AppColors.accent, label: 'Mashq', value: '55%'),
              _RingLegend(color: AppColors.warning, label: 'Turish', value: '88%'),
            ],
          ),
        ],
      ),
    );
  }
}

class _RingLegend extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _RingLegend({required this.color, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
          ],
        ),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: color)),
      ],
    );
  }
}

class _StatsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.6,
      children: const [
        _GridStat(label: 'Qadam', value: '7,420', icon: Icons.directions_walk_rounded, color: AppColors.primary, target: '10,000'),
        _GridStat(label: 'Kaloriya', value: '380', icon: Icons.local_fire_department_rounded, color: AppColors.warning, target: '500 kal'),
        _GridStat(label: 'Masofa', value: '5.2 km', icon: Icons.straighten_rounded, color: AppColors.accent, target: '8 km'),
        _GridStat(label: 'Uyqu', value: '7.5 soat', icon: Icons.bedtime_outlined, color: Color(0xFF818CF8), target: '8 soat'),
      ],
    );
  }
}

class _GridStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final String target;

  const _GridStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.target,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, size: 18, color: color),
              Text(target, style: const TextStyle(fontSize: 10, color: AppColors.onSurfaceMuted)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.onSurface)),
              Text(label, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceMuted)),
            ],
          ),
        ],
      ),
    );
  }
}

class _CalorieChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final spots = [
      FlSpot(0, 220), FlSpot(1, 310), FlSpot(2, 180), FlSpot(3, 450),
      FlSpot(4, 380), FlSpot(5, 290), FlSpot(6, 380),
    ];

    return Container(
      height: 180,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) => FlLine(color: AppColors.divider, strokeWidth: 1),
          ),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (v, _) {
                  const days = ['Du', 'Se', 'Ch', 'Pa', 'Ju', 'Sh', 'Ya'];
                  return Text(days[v.toInt()], style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceMuted));
                },
                reservedSize: 24,
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: AppColors.primary,
              barWidth: 2.5,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.primary.withOpacity(0.1),
              ),
            ),
          ],
          minY: 0,
          maxY: 500,
        ),
      ),
    );
  }
}

class _StepsHistory extends StatelessWidget {
  final List<Map<String, dynamic>> _steps = const [
    {'day': 'Juma', 'steps': 7420, 'progress': 0.74},
    {'day': 'Payshanba', 'steps': 4200, 'progress': 0.42},
    {'day': 'Chorshanba', 'steps': 10300, 'progress': 1.0},
    {'day': 'Seshanba', 'steps': 6800, 'progress': 0.68},
    {'day': 'Dushanba', 'steps': 9100, 'progress': 0.91},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: _steps.asMap().entries.map((e) {
          final item = e.value;
          final isLast = e.key == _steps.length - 1;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    SizedBox(
                      width: 80,
                      child: Text(item['day'], style: const TextStyle(fontSize: 13, color: AppColors.onSurfaceMuted)),
                    ),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: item['progress'],
                          backgroundColor: AppColors.surfaceVariant,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            item['progress'] >= 1.0 ? AppColors.primary : AppColors.accent,
                          ),
                          minHeight: 8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${item['steps']}',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.onSurface),
                    ),
                  ],
                ),
              ),
              if (!isLast) const Divider(height: 1, color: AppColors.divider),
            ],
          );
        }).toList(),
      ),
    );
  }
}
