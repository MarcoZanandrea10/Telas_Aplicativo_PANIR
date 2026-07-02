import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../models/resultado_ano.dart';
import '../widgets/info_card.dart';

class ResultadosPage extends StatelessWidget {
  const ResultadosPage({super.key});

  final List<ResultadoAno> resultados = const [
    ResultadoAno(ano: '2020', pacientes: '1043'),
    ResultadoAno(ano: '2021', pacientes: '1214'),
    ResultadoAno(ano: '2022', pacientes: '955'),
    ResultadoAno(ano: '2023', pacientes: '766'),
    ResultadoAno(ano: '2024', pacientes: '737'),
    ResultadoAno(ano: '2025', pacientes: '807'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Pacientes atendidos',
          style: AppTheme.pageTitle,
        ),
        const SizedBox(height: 16),
        ...resultados.map(
              (item) => Card(
            child: ListTile(
              leading: const Icon(
                Icons.bar_chart,
                color: AppTheme.green,
              ),
              title: Text('Ano ${item.ano}'),
              subtitle: const Text('pacientes atendidos'),
              trailing: Text(
                item.pacientes,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.blue,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const InfoCard(
          title: 'Impacto social',
          icon: Icons.favorite,
          text:
          'O programa contribui para a promoção da alimentação saudável, aumento do acesso à informação e redução de doenças relacionadas à nutrição.',
        ),
      ],
    );
  }
}