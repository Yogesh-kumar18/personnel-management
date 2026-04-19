// lib/screens/leave_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/leave_model.dart';
import '../services/leave_provider.dart';
import '../services/cache_service.dart';
import '../utils/app_theme.dart';
import '../widgets/common_widgets.dart';

class LeaveScreen extends StatefulWidget {
  const LeaveScreen({super.key});
  @override
  State<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends State<LeaveScreen> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LeaveProvider>().fetchAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leave Management'),
        bottom: TabBar(
          controller: _tabCtrl,
          indicatorColor: AppTheme.accent,
          labelColor:     AppTheme.accent,
          unselectedLabelColor: AppTheme.textSecondary,
          labelStyle:     TextStyle(fontFamily: "monospace", fontWeight: FontWeight.w700, letterSpacing: 1),
          tabs: const [
            Tab(text: 'BALANCE'),
            Tab(text: 'HISTORY'),
          ],
        ),
      ),
      body: Consumer<LeaveProvider>(
        builder: (_, provider, __) {
          if (provider.isLoading) return _buildSkeleton();
          if (provider.error != null && provider.balance == null) {
            return ErrorState(message: provider.error!, onRetry: provider.fetchAll);
          }
          return Column(
            children: [
              if (provider.isFromCache)
                OfflineBanner(lastSync: CacheService().getLastSync()),
              Expanded(
                child: RefreshIndicator(
                  color:    AppTheme.accent,
                  onRefresh: provider.fetchAll,
                  child: TabBarView(
                    controller: _tabCtrl,
                    children: [
                      _BalanceTab(balance: provider.balance),
                      _HistoryTab(history: provider.history),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSkeleton() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          ShimmerBox(height: 180, radius: 16),
          const SizedBox(height: 20),
          ...List.generate(4, (_) => const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child:   ShimmerCard(),
          )),
        ],
      ),
    );
  }

  @override
  void dispose() { _tabCtrl.dispose(); super.dispose(); }
}

// ── Balance Tab ───────────────────────────────────────────────

class _BalanceTab extends StatelessWidget {
  final LeaveBalance? balance;
  const _BalanceTab({this.balance});

  @override
  Widget build(BuildContext context) {
    if (balance == null) return const Center(child: Text('No data available'));
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Total circle
          Center(
            child: Container(
              width: 160, height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [AppTheme.accent.withOpacity(0.15), Colors.transparent],
                ),
                border: Border.all(color: AppTheme.accent.withOpacity(0.4), width: 2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('${balance!.totalAvailable}',
                    style: TextStyle(fontFamily: "monospace", 
                      color: AppTheme.accent,
                      fontSize: 52, fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text('TOTAL DAYS',
                    style: TextStyle(fontFamily: "monospace", 
                      color: AppTheme.textSecondary, fontSize: 10, letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),
          const SectionHeader(label: 'Breakdown by Type', icon: Icons.pie_chart_rounded),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: _LeaveTypeCard(label: 'ANNUAL',  days: balance!.annual,  color: AppTheme.accent)),
            const SizedBox(width: 12),
            Expanded(child: _LeaveTypeCard(label: 'SICK',    days: balance!.sick,    color: AppTheme.accentRed)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: _LeaveTypeCard(label: 'CASUAL',  days: balance!.casual,  color: AppTheme.accentGold)),
            const SizedBox(width: 12),
            Expanded(child: _LeaveTypeCard(label: 'EARNED',  days: balance!.earned,  color: AppTheme.accentGreen)),
          ]),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _LeaveTypeCard extends StatelessWidget {
  final String label;
  final int    days;
  final Color  color;
  const _LeaveTypeCard({required this.label, required this.days, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color:        AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border:       Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
            style: TextStyle(fontFamily: "monospace", 
              color: color, fontSize: 10,
              fontWeight: FontWeight.w700, letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Text('$days',
            style: TextStyle(fontFamily: "monospace", 
              color: AppTheme.textPrimary,
              fontSize: 36, fontWeight: FontWeight.w700,
            ),
          ),
          Text('days remaining',
            style: TextStyle(
              color: AppTheme.textSecondary, fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

// ── History Tab ───────────────────────────────────────────────

class _HistoryTab extends StatelessWidget {
  final List<LeaveRecord> history;
  const _HistoryTab({required this.history});

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) {
      return Center(
        child: Text('No leave history found',
          style: TextStyle(color: AppTheme.textSecondary)),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: history.length,
      itemBuilder: (_, i) => _LeaveHistoryCard(record: history[i]),
    );
  }
}

class _LeaveHistoryCard extends StatelessWidget {
  final LeaveRecord record;
  const _LeaveHistoryCard({required this.record});

  @override
  Widget build(BuildContext context) {
    final Color typeColor = _typeColor(record.type);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:        AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border:       Border.all(color: AppTheme.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color:        typeColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(6),
                  border:       Border.all(color: typeColor.withOpacity(0.4)),
                ),
                child: Text(record.type,
                  style: TextStyle(fontFamily: "monospace", 
                    color: typeColor, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1,
                  ),
                ),
              ),
              const Spacer(),
              StatusBadge(status: record.status ?? 'UNKNOWN'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_today_rounded, color: AppTheme.textSecondary, size: 13),
              const SizedBox(width: 6),
              Text(
                '${record.fromDate ?? '?'} → ${record.toDate ?? '?'}',
                style: TextStyle(fontFamily: "monospace", 
                  color: AppTheme.textSecondary, fontSize: 12,
                ),
              ),
            ],
          ),
          if (record.reason != null) ...[
            const SizedBox(height: 8),
            Text(record.reason!,
              style: TextStyle(
                color: AppTheme.textPrimary, fontSize: 13,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Color _typeColor(String type) {
    switch (type.toUpperCase()) {
      case 'ANNUAL': return AppTheme.accent;
      case 'SICK':   return AppTheme.accentRed;
      case 'CASUAL': return AppTheme.accentGold;
      case 'EARNED': return AppTheme.accentGreen;
      default:       return AppTheme.textSecondary;
    }
  }
}
