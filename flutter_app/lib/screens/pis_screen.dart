// lib/screens/pis_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/user_provider.dart';
import '../services/cache_service.dart';
import '../utils/app_theme.dart';
import '../widgets/common_widgets.dart';

class PisScreen extends StatefulWidget {
  const PisScreen({super.key});
  @override
  State<PisScreen> createState() => _PisScreenState();
}

class _PisScreenState extends State<PisScreen> {
  final _formKey    = GlobalKey<FormState>();
  final _nameCtrl   = TextEditingController();
  final _bgCtrl     = TextEditingController();
  final _dobCtrl    = TextEditingController();
  final _groupCtrl  = TextEditingController();
  bool  _editMode   = false;
  bool  _submitting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().fetchProfile();
    });
  }

  void _populateForm(user) {
    _nameCtrl.text  = user.name;
    _bgCtrl.text    = user.bloodGroup ?? '';
    _dobCtrl.text   = user.dob ?? '';
    _groupCtrl.text = user.group ?? '';
  }

  Future<void> _submitUpdate() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);

    final ok = await context.read<UserProvider>().submitUpdateRequest(
      name:       _nameCtrl.text.trim(),
      bloodGroup: _bgCtrl.text.trim(),
      dob:        _dobCtrl.text.trim(),
      group:      _groupCtrl.text.trim(),
    );

    setState(() {
      _submitting = false;
      _editMode   = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(ok
          ? '✓ Update request submitted — pending admin approval'
          : 'Failed to submit request'),
        backgroundColor: ok ? AppTheme.accentGreen.withOpacity(0.2) : AppTheme.accentRed.withOpacity(0.2),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Information'),
        actions: [
          Consumer<UserProvider>(
            builder: (_, p, __) => (p.user != null && !p.isLoading)
              ? IconButton(
                  icon: Icon(_editMode ? Icons.close : Icons.edit_rounded),
                  color: _editMode ? AppTheme.accentRed : AppTheme.accent,
                  onPressed: () {
                    setState(() => _editMode = !_editMode);
                    if (_editMode) _populateForm(p.user!);
                  },
                )
              : const SizedBox(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Consumer<UserProvider>(
        builder: (_, provider, __) {
          if (provider.isLoading) return _buildSkeleton();
          if (provider.user == null) {
            if (provider.error != null) {
              return ErrorState(message: provider.error!, onRetry: provider.fetchProfile);
            }
            return _buildSkeleton();
          }
          final user = provider.user!;
          return Column(
            children: [
              if (provider.isFromCache)
                OfflineBanner(lastSync: CacheService().getLastSync()),
              if (user.updatePending == true)
                _buildPendingBanner(),
              Expanded(
                child: RefreshIndicator(
                  color: AppTheme.accent,
                  onRefresh: provider.fetchProfile,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    child: _editMode
                        ? _buildEditForm(user)
                        : _buildProfileView(user),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPendingBanner() {
    return Container(
      width:   double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color:   AppTheme.accentGold.withOpacity(0.12),
      child: Row(
        children: [
          const Icon(Icons.pending_rounded, color: AppTheme.accentGold, size: 16),
          const SizedBox(width: 8),
          Text('Update request pending admin approval',
            style: TextStyle(fontFamily: "monospace", color: AppTheme.accentGold, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileView(user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Hero card
        Container(
          width:   double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppTheme.surface, AppTheme.surfaceAlt],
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
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(
                      color: AppTheme.accent.withOpacity(0.15),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.accent.withOpacity(0.4), width: 2),
                    ),
                    child: const Icon(Icons.person_rounded, color: AppTheme.accent, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.name,
                          style: TextStyle(fontFamily: "monospace", 
                            color: AppTheme.textPrimary,
                            fontSize: 20, fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                            color:  AppTheme.accentGold.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppTheme.accentGold.withOpacity(0.4)),
                          ),
                          child: Text(user.rank,
                            style: TextStyle(fontFamily: "monospace", 
                              color: AppTheme.accentGold, fontSize: 11, fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color:        AppTheme.background.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.tag_rounded, color: AppTheme.accent, size: 14),
                    const SizedBox(width: 6),
                    Text(user.forceNumber,
                      style: TextStyle(fontFamily: "monospace", 
                        color: AppTheme.accent, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        const SectionHeader(label: 'Service Details', icon: Icons.military_tech_rounded),
        _buildInfoCard([
          InfoRow(label: 'Army Type',     value: user.armyType ?? '—'),
          InfoRow(label: 'Group',         value: user.group ?? '—'),
          InfoRow(label: 'Joining Date',  value: user.joiningDate ?? '—'),
        ]),
        const SizedBox(height: 16),

        const SectionHeader(label: 'Personal Details', icon: Icons.person_outline_rounded),
        _buildInfoCard([
          InfoRow(label: 'Date of Birth', value: user.dob ?? '—'),
          InfoRow(label: 'Blood Group',   value: user.bloodGroup ?? '—',
            valueColor: AppTheme.accentRed),
        ]),
        const SizedBox(height: 80),
      ],
    );
  }

  Widget _buildInfoCard(List<Widget> rows) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color:        AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border:       Border.all(color: AppTheme.cardBorder),
      ),
      child: Column(
        children: rows.expand((r) => [
          r,
          if (r != rows.last) const Divider(height: 1),
        ]).toList(),
      ),
    );
  }

  Widget _buildEditForm(user) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Notice
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color:        AppTheme.accent.withOpacity(0.08),
              borderRadius: BorderRadius.circular(10),
              border:       Border.all(color: AppTheme.accent.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline_rounded, color: AppTheme.accent, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Changes require admin approval before taking effect. Force number and rank cannot be self-edited.',
                    style: TextStyle(color: AppTheme.accent, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(label: 'Editable Fields', icon: Icons.edit_rounded),
          const SizedBox(height: 8),

          _buildField('Full Name', _nameCtrl,
            hint:      'Enter full name',
            validator: (v) => v!.isEmpty ? 'Name is required' : null,
          ),
          const SizedBox(height: 16),
          _buildField('Blood Group', _bgCtrl, hint: 'e.g. B+, O-'),
          const SizedBox(height: 16),
          _buildField('Date of Birth', _dobCtrl, hint: 'YYYY-MM-DD'),
          const SizedBox(height: 16),
          _buildField('Group', _groupCtrl, hint: 'e.g. Alpha, Bravo'),
          const SizedBox(height: 32),

          // Read-only fields notice
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color:        AppTheme.surfaceAlt,
              borderRadius: BorderRadius.circular(10),
              border:       Border.all(color: AppTheme.cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Admin-Only Fields',
                  style: TextStyle(fontFamily: "monospace", 
                    color: AppTheme.textSecondary, fontSize: 12,
                    fontWeight: FontWeight.w700, letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                InfoRow(label: 'Force Number', value: user.forceNumber),
                InfoRow(label: 'Rank',         value: user.rank),
                InfoRow(label: 'Army Type',    value: user.armyType ?? '—'),
              ],
            ),
          ),
          const SizedBox(height: 32),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submitting ? null : _submitUpdate,
              child: _submitting
                ? const SizedBox(width: 20, height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black))
                : const Text('Submit Update Request'),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController ctrl, {
    String? hint,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
          style: TextStyle(fontFamily: "monospace", 
            color: AppTheme.textSecondary, fontSize: 12,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: ctrl,
          validator:  validator,
          style: TextStyle(color: AppTheme.textPrimary),
          decoration: InputDecoration(hintText: hint),
        ),
      ],
    );
  }

  Widget _buildSkeleton() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          ShimmerBox(height: 140, radius: 16),
          const SizedBox(height: 24),
          ShimmerBox(width: 120, height: 14),
          const SizedBox(height: 12),
          const ShimmerCard(),
          const SizedBox(height: 16),
          ShimmerBox(width: 140, height: 14),
          const SizedBox(height: 12),
          const ShimmerCard(),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose(); _bgCtrl.dispose();
    _dobCtrl.dispose();  _groupCtrl.dispose();
    super.dispose();
  }
}
