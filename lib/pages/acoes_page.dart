import 'package:flutter/material.dart';

import '../widgets/info_card.dart';

class AcoesPage extends StatelessWidget {
  const AcoesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        InfoCard(
          title: 'Benefícios das fibras',
          icon: Icons.spa,
          text:
          'Ação educativa sobre os benefícios das fibras para a saúde da mulher.',
        ),
        InfoCard(
          title: 'Alimentação saudável',
          icon: Icons.lunch_dining,
          text:
          'Apresentação sobre hábitos alimentares saudáveis e prevenção de doenças.',
        ),
        InfoCard(
          title: 'Doenças Inflamatórias Intestinais',
          icon: Icons.medication,
          text:
          'Evento de conscientização sobre Doenças Inflamatórias Intestinais.',
        ),
        InfoCard(
          title: 'Campanhas socioeducativas',
          icon: Icons.groups,
          text:
          'Atividades comunitárias voltadas à educação alimentar e promoção da saúde.',
        ),
      ],
    );
  }
}