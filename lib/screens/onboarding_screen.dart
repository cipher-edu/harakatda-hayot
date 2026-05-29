import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingData> _pages = const [
    _OnboardingData(
      icon: Icons.fitness_center_rounded,
      color: Color(0xFF4ADE80),
      emoji: '💪',
      title: 'Harakatda bo\'l!',
      subtitle: 'Sog\'lom turmush tarzi — bu tanlov',
      description: 'Har kuni 30 daqiqa mashq qiling. Biz sizga eng yaxshi mashq rejasini tayyorlaymiz.',
    ),
    _OnboardingData(
      icon: Icons.show_chart_rounded,
      color: Color(0xFF58A6FF),
      emoji: '📊',
      title: 'Natijangni kuz\'at',
      subtitle: 'GPS, qadam, kaloriya — barchasi bitta joyda',
      description: 'Kunlik maqsadlar, haftalik grafiklar va shaxsiy rekordlar — rivojlanishingizni ko\'ring.',
    ),
    _OnboardingData(
      icon: Icons.emoji_events_rounded,
      color: Color(0xFFFFD700),
      emoji: '🏆',
      title: 'Mukofot ol!',
      subtitle: 'Har bir mashq = UniCoin',
      description: 'Yig\'ilgan coinlarni sport tovarlariga, zal abonementiga va sovg\'alarga almashiring.',
    ),
  ];

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: TextButton(
                  onPressed: _finishOnboarding,
                  child: Text('O\'tkazib yuborish', style: TextStyle(color: AppColors.onSurfaceMuted)),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (context, index) => _OnboardingPage(data: _pages[index]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                children: [
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: _pages.length,
                    effect: ExpandingDotsEffect(
                      activeDotColor: AppColors.primary,
                      dotColor: AppColors.divider,
                      dotHeight: 8,
                      dotWidth: 8,
                      expansionFactor: 3,
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () {
                      if (_currentPage < _pages.length - 1) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        _finishOnboarding();
                      }
                    },
                    child: Text(_currentPage < _pages.length - 1 ? 'Keyingi' : 'Boshlash'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final _OnboardingData data;
  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200, height: 200,
            decoration: BoxDecoration(color: data.color.withOpacity(0.08), shape: BoxShape.circle),
            child: Center(
              child: Container(
                width: 140, height: 140,
                decoration: BoxDecoration(color: data.color.withOpacity(0.15), shape: BoxShape.circle),
                child: Center(
                  child: Text(data.emoji, style: const TextStyle(fontSize: 64)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Text(data.title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.onSurface, height: 1.2), textAlign: TextAlign.center),
          const SizedBox(height: 10),
          Text(data.subtitle, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: data.color), textAlign: TextAlign.center),
          const SizedBox(height: 16),
          Text(data.description, style: const TextStyle(fontSize: 14, color: AppColors.onSurfaceMuted, height: 1.7), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _OnboardingData {
  final IconData icon;
  final Color color;
  final String emoji;
  final String title;
  final String subtitle;
  final String description;

  const _OnboardingData({
    required this.icon,
    required this.color,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.description,
  });
}
