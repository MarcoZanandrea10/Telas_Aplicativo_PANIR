import 'package:flutter/material.dart';

import '../widgets/info_card.dart';
import '../widgets/panpir_logo_card.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        PanpirLogoCard(),
        SizedBox(height: 16),
        InfoCard(
          title: 'Sobre o programa',
          icon: Icons.restaurant_menu,
          text:
          'O PANPIR é um programa de atenção nutricional voltado à população de Itajaí e região. '
              'Seu objetivo é promover alimentação saudável, prevenir doenças e auxiliar no tratamento de problemas nutricionais.',
        ),
        InfoCard(
          title: 'Público-alvo',
          icon: Icons.people,
          text:
          'População em situação de vulnerabilidade social, pessoas com risco nutricional e usuários atendidos pela rede de saúde.',
        ),
        InfoCard(
          title: 'Funcionamento',
          icon: Icons.access_time,
          text:
          'Os atendimentos ocorrem durante a semana, nos períodos matutino e vespertino.',
        ),
      ],
    );
  }
}