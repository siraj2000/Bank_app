import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../providers/pin_provider.dart';
import '../../l10n/app_localizations.dart';
import '../navigation/main_navigation_screen.dart';

class PinLockScreen extends StatefulWidget {
  const PinLockScreen({super.key});

  @override
  State<PinLockScreen> createState() => _PinLockScreenState();
}

class _PinLockScreenState extends State<PinLockScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _tryUnlock() {
    final pin = _controller.text.trim();
    if (pin.length != 4) return;

    final l10n = context.l10n;
    final provider = context.read<PinProvider>();
    final ok = provider.verifyPin(pin);
    if (ok) {
      Navigator.of(
        context,
      ).pushReplacement(fadeRoute(const MainNavigationScreen()));
    } else {
      _controller.clear();
      if (provider.failedAttempts >= 3) {
        _showLockedDialog();
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.wrongPin)));
      }
    }
  }

  void _showLockedDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        final l10n = context.l10n;
        return AlertDialog(
          title: Text(l10n.tooManyAttempts),
          content: Text(l10n.logoutAndLoginAgain),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                context.read<PinProvider>().resetAttempts();
                context.read<AuthProvider>().logout();
                Navigator.of(context).popUntil((r) => r.isFirst);
              },
              child: Text(l10n.logoutBtn),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.unlock)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Text(l10n.pinEnterMessage),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              maxLength: 4,
              obscureText: true,
              decoration: InputDecoration(labelText: l10n.pin),
              onChanged: (_) => _tryUnlock(),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _tryUnlock,
                child: Text(l10n.unlock),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
