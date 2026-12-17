import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:unilith_app/features/documentos/presentation/widgets/os_linked_documents_panel.dart';

import '../../../../domain/entities/ordemservico.dart';
import '../../../core/theme.dart';
import '../../../providers/ordemservico_provider.dart';
import '../../../widgets/components/custom_header_with_btn_back.dart';
import '../edit/ordem_servico_form_page.dart';

/// Visualização (somente leitura) da OS, com abas "Dados" e "Arquivos".
class OrdemServicoViewPage extends ConsumerStatefulWidget {
  final int ordemId;

  const OrdemServicoViewPage({super.key, required this.ordemId});

  @override
  ConsumerState<OrdemServicoViewPage> createState() =>
      _OrdemServicoViewPageState();
}

class _OrdemServicoViewPageState extends ConsumerState<OrdemServicoViewPage> {
  OrdemServico? _ordem;
  bool _loading = true;
  bool _showFiles = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final ordem =
        await ref.read(ordemServicoProvider.notifier).getById(widget.ordemId);
    if (!mounted) return;
    setState(() {
      _ordem = ordem;
      _loading = false;
    });
  }

  Future<void> _edit() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OrdemServicoForm(ordemId: widget.ordemId),
      ),
    );
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    final ordem = _ordem;

    return Scaffold(
      backgroundColor: AppColors.lightGray,
      body: SafeArea(
        child: Column(
          children: [
            CustomHeaderWithBtnBack(text: 'Ordem de Serviço #${widget.ordemId}'),
            if (_loading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (ordem == null)
              const Expanded(
                  child: Center(child: Text('Ordem de serviço não encontrada.')))
            else ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: SegmentedButton<bool>(
                        showSelectedIcon: false,
                        segments: const [
                          ButtonSegment(
                              value: false,
                              icon: Icon(Icons.description_outlined),
                              label: Text('Dados')),
                          ButtonSegment(
                              value: true,
                              icon: Icon(Icons.attach_file),
                              label: Text('Arquivos')),
                        ],
                        selected: {_showFiles},
                        onSelectionChanged: (v) =>
                            setState(() => _showFiles = v.first),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      tooltip: 'Editar',
                      onPressed: _edit,
                      icon: const Icon(Icons.edit_outlined),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _showFiles
                    ? OsLinkedDocumentsPanel(
                        ordemId: ordem.id,
                        clienteId: ordem.clientes?.id,
                        clienteNome: ordem.clientes?.nomeEmpresa,
                      )
                    : _DadosTab(ordem: ordem),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DadosTab extends StatelessWidget {
  final OrdemServico ordem;

  const _DadosTab({required this.ordem});

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat.currency(locale: 'pt_BR', symbol: r'R$');
    final vias = ordem.vias
        .map((v) => v.viaCores?.descricao)
        .whereType<String>()
        .join(', ');

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _Section('Cliente', [
          _Row('Nome', ordem.clientes?.nomeEmpresa),
          _Row('Criada em',
              ordem.createdAt == null
                  ? null
                  : DateFormat('dd/MM/yyyy HH:mm').format(ordem.createdAt!)),
        ]),
        _Section('Serviço', [
          _Row('Material', ordem.material),
          _Row('Tamanho', ordem.tamanhoImagem?.toString()),
          _Row('Papel', ordem.papel?.descricao),
          _Row('Vias', vias),
          _Row('Folhas', ordem.quantidadeFolha.toString()),
          if (ordem.possuiNumeracao)
            _Row('Numeração',
                '${ordem.numeracaoInicial} a ${ordem.numeracaoFinal}'),
        ]),
        _Section('Fornecedores', [
          if (ordem.fornecedores.isEmpty) _Row('Fornecedor', null),
          for (final f in ordem.fornecedores)
            _Row(f.fornecedor?.nome ?? 'Fornecedor', money.format(f.custo)),
        ]),
        _Section('Valores', [
          _Row('Custo', money.format(ordem.valorCusto)),
          _Row('Total', money.format(ordem.valorTotal)),
        ]),
        if (ordem.observacao.trim().isNotEmpty)
          _Section('Observações', [
            Text(ordem.observacao, style: TextStyle(color: AppColors.textDark)),
          ]),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _Section(this.title, this.children);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.mediumGray.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark)),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String? value;

  const _Row(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final text = (value == null || value!.trim().isEmpty) ? '—' : value!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 104,
            child: Text(label,
                style: TextStyle(color: AppColors.textGray, fontSize: 13)),
          ),
          Expanded(
            child: Text(text,
                style: TextStyle(
                    color: AppColors.textDark, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
