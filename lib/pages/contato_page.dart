import 'package:flutter/material.dart';

import '../widgets/info_card.dart';

class ContatoPage extends StatelessWidget {
  const ContatoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        InfoCard(
          title: 'Local de atendimento',
          icon: Icons.location_on,
          text:
          'Universidade do Vale do Itajaí - UNIVALI, Campus Itajaí, bloco F7, Unidade de Saúde da Família e Comunitária.',
        ),
        InfoCard(
          title: 'Coordenação',
          icon: Icons.school,
          text:
          'Campus Itajaí, Bloco F2, Sala 402. Rua Uruguai, 458 - Centro, Itajaí - SC.',
        ),
        InfoCard(
          title: 'Telefone',
          icon: Icons.phone,
          text: '(47) 3341-7896',
        ),
        InfoCard(
          title: 'E-mail',
          icon: Icons.email,
          text: 'nutricao.ecs@univali.br',
        ),
      ],
    );
  }
}