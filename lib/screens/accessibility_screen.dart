import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AccessibilityScreen extends StatefulWidget {
  const AccessibilityScreen({super.key});

  @override
  State<AccessibilityScreen> createState() => _AccessibilityScreenState();
}

class _AccessibilityScreenState extends State<AccessibilityScreen> {
  double _textSize = 1.0;
  bool _highContrast = false;
  bool _reduceMotion = false;
  bool _voiceHelp = false;
  bool _subtitles = false;
  int _selectedLang = 0;

  final List<String> _languages = ['O\'zbek', 'Русский', 'English'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Qulaylik sozlamalari'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _textSize = 1.0;
                _highContrast = false;
                _reduceMotion = false;
                _voiceHelp = false;
                _subtitles = false;
                _selectedLang = 0;
              });
            },
            child: const Text('Tiklash', style: TextStyle(color: AppColors.accent)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _InfoCard(),
            const SizedBox(height: 16),
            _Section(
              title: 'Ko\'rish',
              items: [
                _TextSizeSetting(value: _textSize, onChanged: (v) => setState(() => _textSize = v)),
                const Divider(height: 1, color: AppColors.divider),
                _ToggleSetting(
                  icon: Icons.contrast_rounded,
                  label: 'Yuqori kontrast',
                  description: 'Rangli ko\'rinishni kuchaytiradi',
                  value: _highContrast,
                  onChanged: (v) => setState(() => _highContrast = v),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _Section(
              title: 'Harakat',
              items: [
                _ToggleSetting(
                  icon: Icons.animation_rounded,
                  label: 'Harakatni kamaytirish',
                  description: 'Animatsiya va o\'tishlarni kamaytiradi',
                  value: _reduceMotion,
                  onChanged: (v) => setState(() => _reduceMotion = v),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _Section(
              title: 'Ovoz va eshitish',
              items: [
                _ToggleSetting(
                  icon: Icons.mic_rounded,
                  label: 'Ovozli yordam',
                  description: 'Ekrandagi elementlarni o\'qib beradi',
                  value: _voiceHelp,
                  onChanged: (v) => setState(() => _voiceHelp = v),
                ),
                const Divider(height: 1, color: AppColors.divider),
                _ToggleSetting(
                  icon: Icons.closed_caption_rounded,
                  label: 'Subtitrlar',
                  description: 'Video mazmuniga yozma tavsif',
                  value: _subtitles,
                  onChanged: (v) => setState(() => _subtitles = v),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _Section(
              title: 'Til',
              items: [
                _LangSetting(
                  languages: _languages,
                  selected: _selectedLang,
                  onSelect: (i) => setState(() => _selectedLang = i),
                ),
              ],
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.accent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.accent.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.accessibility_new_rounded, color: AppColors.accent, size: 22),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Bu sozlamalar ilovadan foydalanishni osonlashtiradi',
              style: TextStyle(fontSize: 13, color: AppColors.onSurface, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> items;

  const _Section({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 4),
          child: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.onSurfaceMuted)),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }
}

class _ToggleSetting extends StatelessWidget {
  final IconData icon;
  final String label;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleSetting({
    required this.icon,
    required this.label,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: AppColors.onSurface),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 15, color: AppColors.onSurface, fontWeight: FontWeight.w500)),
                Text(description, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
            activeTrackColor: AppColors.primary.withOpacity(0.3),
            inactiveTrackColor: AppColors.surfaceVariant,
            inactiveThumbColor: AppColors.onSurfaceMuted,
          ),
        ],
      ),
    );
  }
}

class _TextSizeSetting extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const _TextSizeSetting({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.text_fields_rounded, size: 20, color: AppColors.onSurface),
              ),
              const SizedBox(width: 14),
              const Text('Matn o\'lchami', style: TextStyle(fontSize: 15, color: AppColors.onSurface, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text('A', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceMuted)),
              Expanded(
                child: Slider(
                  value: value,
                  min: 0.8,
                  max: 1.4,
                  divisions: 6,
                  activeColor: AppColors.primary,
                  inactiveColor: AppColors.divider,
                  onChanged: onChanged,
                ),
              ),
              const Text('A', style: TextStyle(fontSize: 20, color: AppColors.onSurfaceMuted, fontWeight: FontWeight.w700)),
            ],
          ),
          Center(
            child: Text(
              'Namunaviy matn',
              style: TextStyle(
                fontSize: 14 * value,
                color: AppColors.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LangSetting extends StatelessWidget {
  final List<String> languages;
  final int selected;
  final Function(int) onSelect;

  const _LangSetting({required this.languages, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: languages.asMap().entries.map((e) {
          final isSelected = e.key == selected;
          return GestureDetector(
            onTap: () => onSelect(e.key),
            child: Container(
              margin: EdgeInsets.only(bottom: e.key < languages.length - 1 ? 8 : 0),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withOpacity(0.15) : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                ),
              ),
              child: Row(
                children: [
                  Text(e.value, style: TextStyle(fontSize: 15, color: isSelected ? AppColors.primary : AppColors.onSurface, fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal)),
                  const Spacer(),
                  if (isSelected) const Icon(Icons.check_circle_rounded, color: AppColors.primary, size: 20),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
