// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'services/cache_service.dart';
import 'services/user_provider.dart';
import 'services/leave_provider.dart';
import 'services/salary_provider.dart';
import 'screens/main_shell.dart';
import 'utils/app_theme.dart';
import 'utils/app_constants.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait mode
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor:          Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  // Initialize Hive cache
  await CacheService().init();

  runApp(const PersonnelManagementApp());
}

class PersonnelManagementApp extends StatelessWidget {
  const PersonnelManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => LeaveProvider()),
        ChangeNotifierProvider(create: (_) => SalaryProvider()),
      ],
      child: MaterialApp(
        title:        AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme:        AppTheme.dark,
        home:         const SplashWrapper(),
      ),
    );
  }
}

// ── Splash / Boot Screen ──────────────────────────────────────

class SplashWrapper extends StatefulWidget {
  const SplashWrapper({super.key});
  @override
  State<SplashWrapper> createState() => _SplashWrapperState();
}

class _SplashWrapperState extends State<SplashWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double>   _fadeAnim;
  late Animation<double>   _scaleAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _fadeAnim  = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _ctrl, curve: const Interval(0.0, 0.6, curve: Curves.easeOut)));
    _scaleAnim = Tween<double>(begin: 0.85, end: 1).animate(
        CurvedAnimation(parent: _ctrl, curve: const Interval(0.0, 0.6, curve: Curves.easeOut)));

    _ctrl.forward();

    // Navigate to main shell after splash
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder:   (_, __, ___) => const MainShell(),
            transitionDuration: const Duration(milliseconds: 400),
            transitionsBuilder: (_, anim, __, child) =>
                FadeTransition(opacity: anim, child: child),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: ScaleTransition(
            scale: _scaleAnim,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo emblem
                Container(
                  width: 100, height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppTheme.accent.withOpacity(0.25),
                        AppTheme.accent.withOpacity(0.05),
                      ],
                    ),
                    border: Border.all(
                      color: AppTheme.accent.withOpacity(0.5), width: 2),
                  ),
                  child: const Icon(
                    Icons.shield_rounded,
                    color: AppTheme.accent,
                    size:  50,
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  'PERSONNEL',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: 32, letterSpacing: 6,
                  ),
                ),
                Text(
                  'MANAGEMENT SYSTEM',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color:   AppTheme.accent,
                    fontSize: 11, letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 48),
                SizedBox(
                  width: 40,
                  child: LinearProgressIndicator(
                    backgroundColor: AppTheme.surfaceAlt,
                    color:           AppTheme.accent,
                    borderRadius:    BorderRadius.circular(10),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }
}
