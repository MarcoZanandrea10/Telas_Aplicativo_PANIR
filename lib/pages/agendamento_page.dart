import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../widgets/custom_text_field.dart';

class AgendamentoPage extends StatefulWidget {
  const AgendamentoPage({super.key});

  @override
  State<AgendamentoPage> createState() => _AgendamentoPageState();
}

class _AgendamentoPageState extends State<AgendamentoPage> {
  final nomeController = TextEditingController();
  final telefoneController = TextEditingController();
  final idadeController = TextEditingController();
  final motivoController = TextEditingController();

  @override
  void dispose() {
    nomeController.dispose();
    telefoneController.dispose();
    idadeController.dispose();
    motivoController.dispose();
    super.dispose();
  }

  void enviarSolicitacao() {
    if (nomeController.text.isEmpty ||
        telefoneController.text.isEmpty ||
        idadeController.text.isEmpty ||
        motivoController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha todos os campos.'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Solicitação de agendamento enviada com sucesso.'),
      ),
    );

    nomeController.clear();
    telefoneController.clear();
    idadeController.clear();
    motivoController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Solicitar atendimento',
          style: AppTheme.pageTitle,
        ),
        const SizedBox(height: 8),
        const Text(
          'Preencha os dados abaixo para simular uma solicitação de atendimento nutricional.',
        ),
        const SizedBox(height: 20),
        CustomTextField(
          controller: nomeController,
          label: 'Nome completo',
          icon: Icons.person,
        ),
        CustomTextField(
          controller: telefoneController,
          label: 'Telefone',
          icon: Icons.phone,
          keyboardType: TextInputType.phone,
        ),
        CustomTextField(
          controller: idadeController,
          label: 'Idade',
          icon: Icons.cake,
          keyboardType: TextInputType.number,
        ),
        CustomTextField(
          controller: motivoController,
          label: 'Motivo do atendimento',
          icon: Icons.description,
          maxLines: 3,
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: enviarSolicitacao,
          icon: const Icon(Icons.send),
          label: const Text('Enviar solicitação'),
        ),
      ],
    );
  }
}