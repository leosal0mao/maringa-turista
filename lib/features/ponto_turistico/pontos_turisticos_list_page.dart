import 'package:flutter/material.dart';
import 'package:maringa_turista/widgets/ponto_turistico_card.dart';

class PontosTuristicosListPage extends StatelessWidget {
  const PontosTuristicosListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> pontosTuristicos = const [
      {
        'foto':
            'https://assets.ofertorio.com/39/f83ec09569dba2fc911bb94d7486be75.jpg',
        'localizacao': 'Catedral de Maringá',
        'preco': 'R\$ 0.00',
        'endereco': 'Praça da Catedral, s/n - Zona 02',
      },
      {
        'foto':
            'https://www.viajali.com.br/wp-content/uploads/2023/04/parque-do-inga-0.jpg',
        'localizacao': 'Parque do Ingá',
        'preco': 'R\$ 10.00',
        'endereco': 'Av. São Paulo, 1086 - Zona 01',
      },
      {
        'foto':
            'https://goldeninga.com.br/painel-cms/assets/uploads/upload_cad_turismo/item_20/cad_turismo_24f82bcec60bf392f6470f1855f45aa91.jpg',
        'localizacao': 'Teatro Calil Haddad',
        'preco': 'R\$ 20.00',
        'endereco': 'Av. Dr. Luiz Teixeira Mendes, 2500',
      },
      {
        'foto':
            'https://www.viajali.com.br/wp-content/uploads/2023/04/mercadao-de-maringa-0.jpg',
        'localizacao': 'Mercadão Municipal',
        'preco': 'R\$ 0.00',
        'endereco': 'Av. Prudente de Morais - Zona 7',
      },
    ];

    return ListView.builder(
      itemCount: 4,
      itemBuilder: (context, index) {
        final ponto = pontosTuristicos[index];

        return PontoTuristicoCard(
          foto: ponto['foto']!,
          localizacao: ponto['localizacao']!,
          preco: ponto['preco']!,
          endereco: ponto['endereco']!,
        );
      },
    );
  }
}
