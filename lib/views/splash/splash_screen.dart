import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/balance_provider.dart';
import '../../providers/card_provider.dart';
import '../../providers/notification_provider.dart';
import '../../providers/pin_provider.dart';
import '../../providers/settings_provider.dart';
import '../../providers/transaction_provider.dart';
import '../../services/notification_service.dart';
import '../../services/storage_service.dart';
import '../../core/utils/app_routes.dart';
import '../../l10n/app_localizations.dart';
import '../auth/login_screen.dart';
import '../auth/pin_lock_screen.dart';
import '../navigation/main_navigation_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        await _initialize().timeout(const Duration(seconds: 2));
      } catch (_) {
        // If init hangs (permissions, storage issues, etc), do not block the user.
      }
      if (!mounted) return;
      _routeNext();
    });
  }

  Future<void> _initialize() async {
    await StorageService.instance.init();
    // Notification permission dialogs can hang on some devices.
    await NotificationService.instance.init();

    if (!mounted) return;

    final storage = StorageService.instance;

    context.read<SettingsProvider>().initFromStorage(storage);
    context.read<AuthProvider>().initFromStorage(storage);
    context.read<BalanceProvider>().initFromStorage(storage);
    context.read<CardProvider>().initFromStorage(storage);
    context.read<TransactionProvider>().initFromStorage(storage);
    context.read<PinProvider>().initFromStorage(storage);
    context.read<NotificationProvider>().initFromStorage(storage);
  }

  void _routeNext() {
    if (_navigated) return;
    _navigated = true;
    final auth = context.read<AuthProvider>();
    final pin = context.read<PinProvider>();

    final Widget next;
    if (auth.isLoggedIn) {
      next = pin.hasPin ? const PinLockScreen() : const MainNavigationScreen();
    } else {
      next = const LoginScreen();
    }

    Navigator.of(context).pushReplacement(fadeRoute(next));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: _opacity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Icon(
                  Icons.account_balance_rounded,
                  color: theme.colorScheme.primary,
                  size: 44,
                ),
              ),
              const SizedBox(height: 16),
              Text(l10n.smartBank, style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(l10n.loading, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
