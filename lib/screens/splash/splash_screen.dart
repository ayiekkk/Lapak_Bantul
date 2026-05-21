import 'package:flutter/material.dart';
import 'package:lapak_bantul/home.dart';
import 'package:lapak_bantul/screens/auth/login.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Selamat Datang!',
      'description': 'Jelajahi fitur-fitur menarik aplikasi kami.',
      'image': 'assets/onboarding1.png', // Anda bisa mengganti ini dengan path gambar lokal atau ikon
    },
    {
      'title': 'Mudah Digunakan',
      'description': 'Antarmuka yang intuitif untuk pengalaman terbaik Anda.',
      'image': 'assets/onboarding2.png',
    },
    {
      'title': 'Siap Memulai?',
      'description': 'Mari kita mulai petualangan Anda sekarang!',
      'image': 'assets/onboarding3.png',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToHomeScreen() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          PageView.builder(
            controller: _pageController,
            itemCount: onboardingData.length,
            itemBuilder: (context, index) {
              return OnboardingPage(
                title: onboardingData[index]['title']!,
                description: onboardingData[index]['description']!,
                // Untuk contoh ini, kita akan menggunakan ikon sebagai pengganti gambar
                icon: index == 0 ? Icons.waving_hand : (index == 1 ? Icons.lightbulb_outline : Icons.rocket_launch),
              );
            },
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  // Tombol Skip
                  TextButton(
                    onPressed: _goToHomeScreen,
                    child: const Text(
                      'Lewati',
                      style: TextStyle(color: Colors.grey, fontSize: 16.0),
                    ),
                  ),
                  // Indikator Halaman
                  Row(
                    children: List.generate(onboardingData.length, (index) => buildDot(index, context)),
                  ),
                  // Tombol Lanjut/Mulai
                  ElevatedButton(
                    onPressed: () {
                      if (_currentPage == onboardingData.length - 1) {
                        _goToHomeScreen();
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    child: Text(
                      _currentPage == onboardingData.length - 1 ? 'Mulai' : 'Lanjut',
                      style: const TextStyle(fontSize: 16.0),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDot(int index, BuildContext context) {
    return Container(
      height: 10.0,
      width: 10.0,
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.blue : Colors.grey,
        borderRadius: BorderRadius.circular(5.0),
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Icon(
            icon,
            size: 150.0,
            color: Colors.blue,
          ),
          const SizedBox(height: 40.0),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28.0,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20.0),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18.0,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}