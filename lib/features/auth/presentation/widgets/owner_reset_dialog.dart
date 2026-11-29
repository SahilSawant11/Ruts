import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/app_user.dart';
import '../../../../core/auth/auth_controller.dart';
import '../../../../core/auth/auth_repository.dart';
import '../../../../core/licensing/machine_id.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/buttons/named_buttons.dart';
import '../../../../shared/widgets/inputs/app_dropdown.dart';
import '../../../../shared/widgets/inputs/app_text_field.dart';

/// "Forgot password?" from the login screen.
///
/// Staff: the owner resets them from Settings → Users.
/// Owner: send the request code to Caskly support, enter the reset code
/// they send back, and choose a new password.
class OwnerResetDialog extends ConsumerStatefulWidget {
  const OwnerResetDialog({super.key, this.machineId});

  /// For tests; otherwise read from this computer.
  final String? machineId;

  @override
  ConsumerState<OwnerResetDialog> createState() => _OwnerResetDialogState();
}

class _OwnerResetDialogState extends ConsumerState<OwnerResetDialog> {
  final _code = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();

  String? _machineId;
  String? _request;
  List<AppUser> _owners = const [];
  AppUser? _owner;
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(authRepositoryProvider);
    final machineId = widget.machineId ?? await MachineId.get();
    final request = await repo.ownerResetRequest(machineId: machineId);
    final owners = await repo.activeOwners();
    if (!mounted) return;
    setState(() {
      _machineId = machineId;
      _request = request;
      _owners = owners;
      _owner = owners.isEmpty ? null : owners.first;
    });
  }

  @override
  void dispose() {
    for (final c in [_code, _next, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (_owner == null) return;
    if (_next.text != _confirm.text) {
      setState(() => _error = 'New passwords do not match.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(authRepositoryProvider).resetOwnerWithVendorCode(
            machineId: _machineId!,
            ownerId: _owner!.id,
            resetCode: _code.text,
            newPassword: _next.text,
          );
      if (!mounted) return;
      Navigator.of(context).pop(_owner!.username);
    } on ApiException catch (e) {
      setState(() {
        _busy = false;
        _error = e.message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final muted = AppTypography.caption.copyWith(color: AppColors.textSecondaryFor(context), height: 1.45);
    return AlertDialog(
      title: const Text('Forgot password?'),
      content: SizedBox(
        width: 440,
        child: _request == null
            ? const Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Center(child: CircularProgressIndicator()),
              )
            : SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Cashier or manager? Ask the owner to reset your password in Settings → Users.', style: muted),
                    const SizedBox(height: AppSpacing.md),
                    Text('Owner? Send this request code to Caskly support. They will send you a reset code.',
                        style: muted),
                    const SizedBox(height: AppSpacing.sm),
                    _requestBox(context),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      label: 'RESET CODE',
                      hint: 'RESET1.…',
                      controller: _code,
                      autofocus: true,
                      showPasteButton: true,
                    ),
                    if (_owners.length > 1) ...[
                      const SizedBox(height: AppSpacing.md),
                      AppDropdown<AppUser>(
                        label: 'OWNER ACCOUNT',
                        items: _owners,
                        value: _owner,
                        itemLabel: (u) => '${u.displayName} (${u.username})',
                        onChanged: (u) => setState(() => _owner = u ?? _owner),
                      ),
                    ] else if (_owner != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Text('Resets the owner account "${_owner!.username}".', style: muted),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(label: 'NEW PASSWORD', controller: _next, obscureText: true),
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      label: 'CONFIRM NEW PASSWORD',
                      controller: _confirm,
                      obscureText: true,
                      onSubmitted: (_) => _submit(),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text('At least ${AuthRepository.minPasswordLength} characters. Your store data is not touched.',
                        style: muted),
                    if (_error != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Text(_error!, style: AppTypography.caption.copyWith(color: AppColors.danger)),
                    ],
                  ],
                ),
              ),
      ),
      actions: [
        SecondaryButton(label: 'Cancel', onPressed: () => Navigator.of(context).pop()),
        PrimaryButton(
          label: _busy ? 'Saving…' : 'Set new password',
          onPressed: _busy || _request == null || _owner == null ? null : _submit,
        ),
      ],
    );
  }

  Widget _requestBox(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
      decoration: BoxDecoration(
        color: AppColors.backgroundFor(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderFor(context)),
      ),
      child: Row(
        children: [
          Expanded(
            child: SelectableText(
              _request!,
              key: const ValueKey('owner-reset-request'),
              style: AppTypography.mono.copyWith(fontSize: 15, letterSpacing: 1.2, fontWeight: FontWeight.w600),
            ),
          ),
          IconButton(
            tooltip: 'Copy',
            icon: const AppIcon(AppIcons.paste, size: 18),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: _request!));
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request code copied')));
            },
          ),
        ],
      ),
    );
  }
}
