// lib/screens/salary_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/salary_model.dart';
import '../services/salary_provider.dart';
import '../services/cache_service.dart';
import '../utils/app_theme.dart';
import '../widgets/common_widgets.dart';

class SalaryScreen extends StatefulWidget {
  const SalaryScreen({super.key});
  @override
  State<SalaryScreen> createState() => _SalaryScreenState();
}

class _SalaryScreenState extends State<SalaryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SalaryProvider>().fetchSalaryList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Salary Management')),
      body: Consumer<SalaryProvider>(
        builder: (_, provider, __) {
          if (provider.isLoading) return _buildSkeleton();
          if (provider.error != null && provider.salaries.isEmpty) {
            return ErrorState(message: provider.error!, onRetry: provider.fetchSalaryList);
          }
          return Column(
            children: [
              if (provider.isFromCache)
                OfflineBanner(lastSync: CacheService().getLastSync()),
              if (provider.salaries.isNotEmpty)
                _buildLatestHighlight(provider.salaries.first),
              Expanded(
                child: RefreshIndicator(
                  color:    AppTheme.accent,
                  onRefresh: provider.fetchSalaryList,
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                    itemCount: provider.salaries.length,
                    itemBuilder: (_, i) => _SalaryCard(salary: provider.salaries[i]),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLatestHighlight(SalaryModel salary) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.accent.withOpacity(0.12),
            AppTheme.accentGreen.withOpacity(0.08),
          ],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.accent.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.payments_rounded, color: AppTheme.accent, size: 18),
              const SizedBox(width: 8),
              Text('LATEST MONTH',
                style: TextStyle(fontFamily: "monospace", 
                  color: AppTheme.accent, fontSize: 11,
                  fontWeight: FontWeight.w700, letterSpacing: 1.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(salary.month,
            style: TextStyle(fontFamily: "monospace", 
              color: AppTheme.textPrimary, fontSize: 22, fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('₹',
                style: TextStyle(
                  color: AppTheme.accentGreen, fontSize: 18, fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 2),
              Text(
                _fmt(salary.netPay),
                style: TextStyle(fontFamily: "monospace", 
                  color: AppTheme.accentGreen, fontSize: 40, fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('net pay',
                  style: TextStyle(
                    color: AppTheme.textSecondary, fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _QuickStat(label: 'Basic',      value: _fmt(salary.basicPay),   color: AppTheme.textPrimary),
              const SizedBox(width: 20),
              _QuickStat(label: 'Allowances', value: _fmt(salary.allowances), color: AppTheme.accentGold),
              const SizedBox(width: 20),
              _QuickStat(label: 'Deductions', value: _fmt(salary.deductions), color: AppTheme.accentRed),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkeleton() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          ShimmerBox(height: 180, radius: 16),
          const SizedBox(height: 16),
          ...List.generate(5, (_) => const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child:   ShimmerCard(),
          )),
        ],
      ),
    );
  }

  String _fmt(double? val) => val != null ? val.toStringAsFixed(0) : '—';
}

class _QuickStat extends StatelessWidget {
  final String label;
  final String value;
  final Color  color;
  const _QuickStat({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
          style: TextStyle(fontFamily: "monospace", color: AppTheme.textSecondary, fontSize: 10)),
        Text('₹$value',
          style: TextStyle(fontFamily: "monospace", color: color, fontSize: 16, fontWeight: FontWeight.w700)),
      ],
    );
  }
}

// ── Salary Card ───────────────────────────────────────────────

class _SalaryCard extends StatefulWidget {
  final SalaryModel salary;
  const _SalaryCard({required this.salary});
  @override
  State<_SalaryCard> createState() => _SalaryCardState();
}

class _SalaryCardState extends State<_SalaryCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.salary;
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:        AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border:       Border.all(
            color: _expanded ? AppTheme.accent.withOpacity(0.4) : AppTheme.cardBorder,
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    color:        AppTheme.accentGreen.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                    border:       Border.all(color: AppTheme.accentGreen.withOpacity(0.3)),
                  ),
                  child: const Icon(Icons.description_rounded,
                    color: AppTheme.accentGreen, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.month,
                        style: TextStyle(fontFamily: "monospace", 
                          color: AppTheme.textPrimary,
                          fontSize: 16, fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text('Net: ₹${s.netPay?.toStringAsFixed(0) ?? '—'}',
                        style: TextStyle(
                          color: AppTheme.accentGreen, fontSize: 13, fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  _expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                  color: AppTheme.textSecondary,
                ),
              ],
            ),
            if (_expanded) ...[
              const SizedBox(height: 16),
              const Divider(color: AppTheme.cardBorder),
              const SizedBox(height: 12),
              _detailRow('Basic Pay',   s.basicPay,   AppTheme.textPrimary),
              _detailRow('Allowances',  s.allowances, AppTheme.accentGold),
              _detailRow('Deductions',  s.deductions, AppTheme.accentRed, prefix: '-'),
              const Divider(color: AppTheme.cardBorder),
              _detailRow('Net Pay',     s.netPay,     AppTheme.accentGreen, bold: true),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _downloadPdf(s.pdfUrl),
                  icon:  const Icon(Icons.download_rounded, size: 16),
                  label: const Text('Download Slip'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.accent,
                    side: const BorderSide(color: AppTheme.accent),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, double? value, Color color, {
    String prefix = '', bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
            style: TextStyle(
              color: AppTheme.textSecondary, fontSize: 13,
            ),
          ),
          Text(
            '$prefix₹${value?.toStringAsFixed(0) ?? '—'}',
            style: TextStyle(fontFamily: "monospace", 
              color:      color,
              fontSize:   bold ? 18 : 15,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _downloadPdf(String? url) async {
    if (url == null) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('PDF download simulated — backend running required'),
        ));
      }
    }
  }
}
