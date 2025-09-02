import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/user_provider.dart';
import '../providers/certificate_provider.dart';
import '../utils/constants.dart';
import '../utils/colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _logoCtrl, _fadeCtrl;
  late final Animation<double> _logoAnim, _fadeAnim;

  @override
  void initState() {
    super.initState();
    _logoCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _logoAnim = CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut);
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);
    _start();
  }

  Future<void> _start() async {
    _logoCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 800));
    _fadeCtrl.forward();
    final appState = context.read<AppStateProvider>();
    final themeProv = context.read<ThemeProvider>();
    final userProv = context.read<UserProvider>();
    final certProv = context.read<CertificateProvider>();
    await Future.wait([
      appState.initialize(),
      themeProv.initialize(),
      userProv.initialize(),
      certProv.initialize(),
    ]);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    final route = appState.isFirstLaunch ? AppConstants.onboardingRoute : AppConstants.homeRoute;
    context.go(route);
  }

  @override void dispose() { _logoCtrl.dispose(); _fadeCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.primaryGradient,
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 2),
              AnimatedBuilder(
                animation: _logoAnim,
                builder: (_, __) => Transform.scale(
                  scale: _logoAnim.value,
                  child: Column(
                    children: [
                      Container(
                        width: 120, height: 120,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                          boxShadow: [ BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10)) ],
                        ),
                        child: const Icon(Icons.verified_user, size: 60, color: Colors.white),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        AppConstants.appName,
                        style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 8),
                      FadeTransition(
                        opacity: _fadeAnim,
                        child: const Text(
                          AppConstants.appTagline,
                          style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(flex: 2),
              FadeTransition(
                opacity: _fadeAnim,
                child: Column(
                  children: const [
                    SizedBox(width: 30, height: 30, child: CircularProgressIndicator(strokeWidth: 3, valueColor: AlwaysStoppedAnimation<Color>(Colors.white70))),
                    SizedBox(height: 16),
                    Text('Initializing blockchain...', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  ],
                ),
              ),
              const Spacer(),
              FadeTransition(
                opacity: _fadeAnim.drive(Tween<double>(begin: 0.0, end: 0.6)),
                child: Text('Version ${AppConstants.appVersion}', style: TextStyle(color: Colors.white70, fontSize: 12)),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
