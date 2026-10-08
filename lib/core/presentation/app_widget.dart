import 'dart:async';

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
    WidgetsBinding.instance.addPostFrameCallback((_) => _retryPendingDocuments());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _retryPendingDocuments();
  }

  /// Reenvia, em silêncio (sem abrir login), arquivos que ficaram pendentes
  /// por falta de internet ou de login. Se não há nada pendente, não faz nada.
  void _retryPendingDocuments() {
    unawaited(ref.read(documentSyncControllerProvider).run());
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unilith App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 35, 99, 235),),
        useMaterial3: true,
      ),
      home: const AppPage(),
    );
  }
}
