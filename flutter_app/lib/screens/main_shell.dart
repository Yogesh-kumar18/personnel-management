// lib/screens/main_shell.dart
import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import 'pis_screen.dart';
import 'leave_screen.dart';
import 'salary_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  static const _screens = [
    PisScreen(),
    LeaveScreen(),
    SalaryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color:  AppTheme.surface,
          border: Border(top: BorderSide(color: AppTheme.cardBorder)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon:      Icons.person_rounded,
                  label:     'PIS',
                  active:    _selectedIndex == 0,
                  onTap:     () => setState(() => _selectedIndex = 0),
                ),
                _NavItem(
                  icon:      Icons.event_note_rounded,
                  label:     'Leave',
                  active:    _selectedIndex == 1,
                  onTap:     () => setState(() => _selectedIndex = 1),
                ),
                _NavItem(
                  icon:      Icons.payments_rounded,
                  label:     'Salary',
                  active:    _selectedIndex == 2,
                  onTap:     () => setState(() => _selectedIndex = 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String   label;
  final bool     active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color:        active ? AppTheme.accent.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
              color: active ? AppTheme.accent : AppTheme.textSecondary,
              size:  24,
            ),
            const SizedBox(height: 4),
            Text(label,
              style: TextStyle(fontFamily: "monospace", 
                color:       active ? AppTheme.accent : AppTheme.textSecondary,
                fontSize:    12,
                fontWeight:  FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
