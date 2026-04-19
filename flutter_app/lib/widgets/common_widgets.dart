// lib/widgets/common_widgets.dart
import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

// ── Shimmer Skeleton ─────────────────────────────────────────

class ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double radius;

  const ShimmerBox({
    super.key,
    this.width  = double.infinity,
    this.height = 16,
    this.radius = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width:  width,
      height: height,
      decoration: BoxDecoration(
        color:        AppTheme.surfaceAlt,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

class ShimmerCard extends StatelessWidget {
  const ShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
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
          const ShimmerBox(width: 140, height: 14),
          const SizedBox(height: 10),
          const ShimmerBox(height: 12),
          const SizedBox(height: 6),
          const ShimmerBox(width: 200, height: 12),
        ],
      ),
    );
  }
}

// ── Offline Banner ────────────────────────────────────────────

class OfflineBanner extends StatelessWidget {
  final String? lastSync;
  const OfflineBanner({super.key, this.lastSync});

  @override
  Widget build(BuildContext context) {
    return Container(
      width:   double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color:   AppTheme.accentAmber.withOpacity(0.15),
      child: Row(
        children: [
          const Icon(Icons.wifi_off_rounded, color: AppTheme.accentAmber, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              lastSync != null
                  ? 'Offline — showing cached data (synced: ${_formatSync(lastSync!)})'
                  : 'Offline — showing cached data',
              style: TextStyle(fontFamily: "monospace", 
                color: AppTheme.accentAmber,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatSync(String iso) {
    try {
      final dt = DateTime.parse(iso).toLocal();
      return '${dt.day}/${dt.month} ${dt.hour.toString().padLeft(2,'0')}:${dt.minute.toString().padLeft(2,'0')}';
    } catch (_) {
      return iso;
    }
  }
}

// ── Section Header ────────────────────────────────────────────

class SectionHeader extends StatelessWidget {
  final String label;
  final IconData? icon;
  const SectionHeader({super.key, required this.label, this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, color: AppTheme.accent, size: 16),
            const SizedBox(width: 8),
          ],
          Text(
            label.toUpperCase(),
            style: TextStyle(fontFamily: "monospace", 
              color:       AppTheme.accent,
              fontSize:    13,
              fontWeight:  FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(child: Divider(color: AppTheme.cardBorder)),
        ],
      ),
    );
  }
}

// ── Info Row ──────────────────────────────────────────────────

class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(label,
              style: TextStyle(fontFamily: "monospace", 
                color: AppTheme.textSecondary, fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(value,
              style: TextStyle(
                color: valueColor ?? AppTheme.textPrimary,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Status Badge ──────────────────────────────────────────────

class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (status.toUpperCase()) {
      case 'APPROVED': color = AppTheme.accentGreen;  break;
      case 'PENDING':  color = AppTheme.accentAmber;  break;
      case 'REJECTED': color = AppTheme.accentRed;    break;
      default:         color = AppTheme.textSecondary; break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color:        color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border:       Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(
        status,
        style: TextStyle(fontFamily: "monospace", color: color, fontSize: 10, fontWeight: FontWeight.w600),
      ),
    );
  }
}

// ── Error State ───────────────────────────────────────────────

class ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  const ErrorState({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.signal_wifi_connected_no_internet_4_rounded,
            color: AppTheme.accentRed, size: 52),
          const SizedBox(height: 16),
          Text(message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.textSecondary, fontSize: 14,
            ),
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon:  const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Retry'),
            ),
          ],
        ],
      ),
    );
  }
}
