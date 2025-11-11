import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'product_feed_page.dart';

class OnboardingPage extends StatefulWidget {
  @override
  _OnboardingPageState createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _index = 0;

  final List<_OnboardSlide> slides = [
    _OnboardSlide(
      title: 'НАШИ СОТРУДНИКИ — НАША ЦЕННОСТЬ',
      subtitle:
          'ИТЕКО — лидер по инновациям и объёмам услуг в транспортной логистике.',
      image: Icons.people,
    ),
    _OnboardSlide(
      title: 'Мы создаём передовые условия труда',
      subtitle:
          'Прозрачная система оплаты, современный автопарк и развитие компетенций.',
      image: Icons.work,
    ),
    _OnboardSlide(
      title: 'Лидеры транспортной логистики',
      subtitle:
          'Междугородние перевозки, мультимодальные решения, складская логистика.',
      image: Icons.local_shipping,
    ),
  ];

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seenOnboarding', true);
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => ProductFeedPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Привет от ИТЕКО'),
        actions: [
          TextButton(
            onPressed: _completeOnboarding,
            child: Text('Пропустить', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: slides.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) {
                final s = slides[i];
                return Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        s.image,
                        size: 96,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        s.title,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        s.subtitle,
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(slides.length, (i) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: _index == i ? 24 : 10,
                height: 10,
                decoration: BoxDecoration(
                  color: _index == i
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),
          SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                if (_index == slides.length - 1) {
                  _completeOnboarding();
                } else {
                  _controller.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                }
              },
              child: Text(_index == slides.length - 1 ? 'Начать' : 'Далее'),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardSlide {
  final String title;
  final String subtitle;
  final IconData image;
  _OnboardSlide({
    required this.title,
    required this.subtitle,
    required this.image,
  });
}
