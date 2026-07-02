import 'package:flutter/material.dart';

import '../widgets/info_card.dart';

class ServicosPage extends StatelessWidget {
  const ServicosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        InfoCard(
          title: 'Consulta nutricional',
          icon: Icons.assignment_ind,
          text:
          'Atendimento individualizado para avaliar hábitos alimentares, rotina de vida e necessidades nutricionais.',
        ),
        InfoCard(
          title: 'Avaliação antropométrica',
          icon: Icons.monitor_weight,
          text:
          'Verificação de peso, estatura e outros dados importantes para o diagnóstico nutricional.',
        ),
        InfoCard(
          title: 'Diagnóstico nutricional',
          icon: Icons.health_and_safety,
          text:
          'Análise da situação nutricional do paciente, considerando dados físicos, alimentares e exames.',
        ),
        InfoCard(
          title: 'Orientações alimentares',
          icon: Icons.eco,
          text:
          'Recomendações e prescrição de dietas de acordo com a realidade social e necessidade de cada pessoa.',
        ),
      ],
    );
  }
}