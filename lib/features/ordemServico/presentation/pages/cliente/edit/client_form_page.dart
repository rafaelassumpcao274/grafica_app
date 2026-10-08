import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:unilith_app/features/ordemServico/presentation/widgets/components/custom_btn.dart';
import 'package:unilith_app/features/ordemServico/presentation/widgets/components/custom_header_with_btn_back.dart';

import '../../../../../documentos/presentation/pages/client_documents_page.dart';
import '../../../../domain/entities/clientes.dart';
import '../../../../domain/vos/documento.dart';
import '../../../core/theme.dart';
import '../../../providers/clientes_provider_refactored.dart';
import '../../../widgets/components/cpf_cnpj_form_field.dart';
import '../../../widgets/components/custom_text_input.dart';
import 'client_form_view_model.dart';

class ClientForm extends ConsumerStatefulWidget {
  final String? clienteId;

  const ClientForm({super.key, this.clienteId});

  @override
  ConsumerState<ClientForm> createState() => _ClientFormState();
}

class _ClientFormState extends ConsumerState<ClientForm> {
  final _formKey = GlobalKey<FormState>();

  String? get clienteId => widget.clienteId;

  @override
  Widget build(BuildContext context) {
    final clienteNotifierAsync = ref.watch(clientesNotifierProvider);

    return clienteNotifierAsync.when(
      data: (clienteNotifier) {
        final viewModel = ref.watch(clientFormViewModelProvider(clienteId));

        if (viewModel.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.lightGray,
    body: SafeArea(child:
        Column(
          children: [
            CustomHeaderWithBtnBack(text: clienteId != null ? 'Editar Cliente' : 'Cadastrar Cliente'),
            Expanded(
              // Uma única rolagem (antes havia um SingleChildScrollView dentro
              // de outro, o que criava uma camada de viewport à toa).
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    CustomTextInput(
                      controller: viewModel.nameController,
                      hintText: 'Nome da Empresa',
                      icon: Icons.domain,
                    ),
                    const SizedBox(height: 16),
                    CustomTextInput(
                      controller: viewModel.emailController,
                      hintText: 'E-mail',
                      icon: Icons.alternate_email,
                    ),
                    const SizedBox(height: 16),
                    CpfCnpjFormField(
                      controller: viewModel.cpfController,
                      validator: (value) => Documento(value ?? '').validator(),
                    ),
                    const SizedBox(height: 16),
                    if (clienteId != null) ...[
                      OutlinedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ClientDocumentsPage(
                              clienteId: clienteId!,
                              clienteNome: viewModel.nameController.text,
                            ),
                          ),
                        ),
                        icon: const Icon(Icons.folder_open),
                        label: const Text('Arquivos do cliente'),
                      ),
                      const SizedBox(height: 16),
                    ],
                    CustomBtn(
                        text: 'Salvar Cliente',
                        onTap: () async {
                          if (!_formKey.currentState!.validate()) return;
                          await viewModel.saveCliente(clienteId);
                          if (context.mounted) Navigator.pop(context);
                        }),
                  ],
                ),
              ),
            ),
          ],
        )
    )
        );
      },
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, stack) => Scaffold(body: Center(child: Text('Erro: $err'))),
    );
  }
}
