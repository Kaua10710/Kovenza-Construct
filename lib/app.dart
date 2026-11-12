import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'features/cart/domain/cart_controller.dart';
import 'features/cart/presentation/cart_scope.dart';
import 'features/shell/presentation/main_shell_page.dart';

class KovenzaApp extends StatefulWidget {
  const KovenzaApp({super.key, this.cartController, this.home});

  /// Permite injetar um carrinho nos testes. Padrão: carrinho da demonstração.
  final CartController? cartController;

  /// Tela inicial (padrão: [MainShellPage]).
  final Widget? home;

  @override
  State<KovenzaApp> createState() => _KovenzaAppState();
}

class _KovenzaAppState extends State<KovenzaApp> {
  late final CartController _cart =
      widget.cartController ?? CartController.demo();

  @override
  void dispose() {
    if (widget.cartController == null) _cart.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [Locale('pt', 'BR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      builder: (context, child) => CartScope(controller: _cart, child: child!),
      home: widget.home ?? const MainShellPage(),
    );
  }
}
