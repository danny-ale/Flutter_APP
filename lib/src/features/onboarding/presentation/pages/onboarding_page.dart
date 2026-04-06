import 'package:flutter/material.dart';

import '../../../../app/router/app_router.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late PageController _pageController;
  int _currentPage = 0;

  final List<OnboardingScreen> screens = [
    OnboardingScreen(
      title: 'Rastrea tu viaje',
      subtitle: '',
      description: '',
      icon: Icons.location_on,
      backgroundColor: const Color(0xFF2563EB),
      hasImage: true,
    ),
    OnboardingScreen(
      title: 'Bienvenido a',
      subtitle: 'MoveNow',
      description: 'La mejor forma de moverte por la ciudad. Rastrea tus viajes en tiempo real, recibe actualizaciones instantáneas y disfruta de una experiencia de viaje sin complicaciones.',
      imageUrl: 'https://images.unsplash.com/photo-1449965408869-eaa3f722e40d?q=80&w=1000&auto=format&fit=crop',
      backgroundColor: const Color(0xFF8B4513),
      hasImage: true,
    ),
    OnboardingScreen(
      title: 'Métodos de pago fáciles',
      subtitle: '',
      description: 'Tenemos varios métodos de pago disponibles para ti: Billetera virtual, Tarjetas de Crédito-Débito, entre otros.',
      icon: Icons.credit_card,
      backgroundColor: const Color(0xFF2563EB),
      hasImage: false,
    ),
    OnboardingScreen(
      title: 'Mejoremos tu día',
      subtitle: 'con MoveNow',
      description: 'Crea una cuenta para empezar a rastrear tus viajes y recibir actualizaciones. Es fácil registrarse:',
      icon: Icons.person,
      backgroundColor: const Color(0xFF2563EB),
      hasImage: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < screens.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _goToLogin();
    }
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, AppRouter.login);
  }

  void _skip() {
    Navigator.pushReplacementNamed(context, AppRouter.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: screens.length,
            itemBuilder: (context, index) {
              return OnboardingScreenWidget(
                screen: screens[index],
                onNext: _nextPage,
                onSkip: _skip,
                isLastPage: index == screens.length - 1,
                currentPage: index,
                totalPages: screens.length,
              );
            },
          ),
        ],
      ),
    );
  }
}

class OnboardingScreen {
  final String title;
  final String subtitle;
  final String description;
  final IconData? icon;
  final String? imageUrl;
  final Color backgroundColor;
  final bool hasImage;

  OnboardingScreen({
    required this.title,
    required this.subtitle,
    required this.description,
    this.icon,
    this.imageUrl,
    required this.backgroundColor,
    required this.hasImage,
  });
}

class OnboardingScreenWidget extends StatelessWidget {
  final OnboardingScreen screen;
  final VoidCallback onNext;
  final VoidCallback onSkip;
  final bool isLastPage;
  final int currentPage;
  final int totalPages;

  const OnboardingScreenWidget({
    super.key,
    required this.screen,
    required this.onNext,
    required this.onSkip,
    required this.isLastPage,
    required this.currentPage,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: screen.imageUrl == null
            ? LinearGradient(
                colors: [screen.backgroundColor, screen.backgroundColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        image: screen.imageUrl != null
            ? DecorationImage(
                image: NetworkImage(screen.imageUrl!),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.5),
                  BlendMode.darken,
                ),
              )
            : null,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: onSkip,
                  child: const Text(
                    'Omitir',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (screen.icon != null)
                      Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.15),
                        ),
                        child: Icon(
                          screen.icon,
                          size: 90,
                          color: Colors.white,
                        ),
                      ),
                    const SizedBox(height: 50),
                    Text(
                      screen.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    if (screen.subtitle.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        screen.subtitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    if (screen.description.isNotEmpty)
                      Text(
                        screen.description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          height: 1.6,
                        ),
                      ),
                  ],
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      totalPages,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        width: index == currentPage ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: index == currentPage
                              ? Colors.white
                              : Colors.white38,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: onNext,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 4,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isLastPage ? 'Comenzar' : 'Siguiente',
                            style: const TextStyle(
                              color: Color(0xFF2563EB),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(
                            Icons.arrow_forward,
                            color: Color(0xFF2563EB),
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
