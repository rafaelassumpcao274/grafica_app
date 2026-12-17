import 'dart:async';

import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/documentos/domain/provider/documentos_providers.dart';
import '../../features/ordemServico/presentation/pages/app_page.dart';


class AppWidget extends ConsumerStatefulWidget {
  const AppWidget({super.key});

  @override
  ConsumerState<AppWidget> createState() => _AppWidgetState();
}

class _AppWidgetState extends ConsumerState<AppWidget>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Na abertura do app a prioridade é desenhar a primeira tela; o reenvio
    // de pendentes espera a interface assentar.
    _scheduleRetryPendingDocuments(const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _retryTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _scheduleRetryPendingDocuments(const Duration(seconds: 2));
    }
  }

  Timer? _retryTimer;

  /// Reenvia, em silêncio (sem abrir login), arquivos que ficaram pendentes
  /// por falta de internet ou de login. Roda depois de [delay] para não
  /// competir com os primeiros frames (abertura ou volta ao app) e, se não há
  /// nada pendente, não faz nada. Chamadas seguidas reiniciam a espera.
  void _scheduleRetryPendingDocuments(Duration delay) {
    _retryTimer?.cancel();
    _retryTimer = Timer(delay, () {
      if (!mounted) return;
      unawaited(ref.read(documentSyncControllerProvider).run());
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unilith App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 35, 99, 235),),
        useMaterial3: true,
        // A transição padrão do Material 3 no Android (zoom) tira um
        // instantâneo da tela inteira, caro em GPU fraca. Fade + subida é bem
        // mais leve de desenhar.
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
      ),
      home: const AppPage(),
    );
  }
}
