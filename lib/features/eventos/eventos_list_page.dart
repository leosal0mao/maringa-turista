import 'package:flutter/material.dart';
import 'package:maringa_turista/widgets/evento_card.dart';

class EventosListPage extends StatefulWidget {
  const EventosListPage({super.key});

  @override
  State<EventosListPage> createState() => _EventosListPageState();
}

class _EventosListPageState extends State<EventosListPage> {
  // Lista original e completa de eventos (constante)
  final List<Map<String, String>> _eventos = const [
    {
      'foto':
          'https://eventos.maringa.com/storage/eventos/festival-do-chai-2025-em-maringa-l6fMe.webp',
      'nomeEvento': 'Festival do Chai',
      'data': '15/09',
      'endereco': 'Consulte os endereços.',
      'descricao':
          'Várias cafeterias da cidade estão participando do Festival do Chai, promovido pela Kãnfa Chás Especiais, que tem como objetivo divulgar mais a cultura dos chás indianos pela região. Durante o evento, é possível experimentar uma opção especial de bebida e comida por R\$ 28,00. Serão três tipos de chai disponíveis: Namastê Chai, Mama Chai e Vital Chai e poderá escolher se quer a bebida quente ou gelada, com leite ou água, e ainda combinar com opções doces ou salgadas.',
    },
    {
      'foto':
          'https://eventos.maringa.com/storage/eventos/circuito-sesc-de-xadrez-2025-em-maringa-GGpsU.webp',
      'nomeEvento': 'Circuito Sesc de Xadrez 2025',
      'data': '25/10',
      'endereco': 'ACEMA - Av. Kakogawa, 50 - Parque das Grevileas',
      'descricao':
          'O evento, organizado pelo Sesc Paraná com apoio técnico da Federação de Xadrez do Paraná, oferece inscrições gratuitas para jovens de 8 a 18 anos (categorias Sub-8 a Sub-18). Na Categoria Aberto, a taxa é de R\$ 15,00 para trabalhadores do comércio e R\$ 30,00 para o público em geral.',
    },
    {
      'foto':
          'https://eventos.maringa.com/storage/eventos/nando-reis-em-maringa-TklRJ.webp',
      'nomeEvento': 'Nando Reis em Maringá',
      'data': '14/11',
      'endereco':
          'Paraná Expo Rodovia PR-317,Km 5, 5428 - Jardim Industrial, Maringá',
      'descricao':
          'Nando Reis, um dos maiores nomes da música brasileira, se apresenta em Maringá em novembro com a turnê "Nando Hits", que celebra mais de 40 anos de carreira do cantor. Com um repertório que percorre sua trajetória musical, o show inclui sucessos como “Dois Rios” (parceria com Samuel Rosa e Lô Borges), “Onde Você Mora”, “All Star”, além de faixas do álbum "Uma Estrela Misteriosa Revelará o Segredo", seu lançamento mais recente. A apresentação contará com a participação especial de Sebastião Reis, filho de Nando, que é violonista e vocalista da banda COLOMY. A banda que acompanha Nando Reis é formada por Eduardo Schuler (bateria), Walter Villaça (guitarras), Felipe Cambraia (baixo) e Alex Veley (teclados).',
    },
    {
      'foto':
          'https://eventos.maringa.com/storage/eventos/rotary-run-maringa-ingatubos-2025-TgQxb.webp',
      'nomeEvento': 'Rotary Run Maringá Ingatubos 2025',
      'data': '30/11',
      'endereco': 'Conferir na programação',
      'descricao':
          'A primeira edição da Rotary Run Maringá Ingatubos acontecerá no dia 30 de novembro de 2025 e vai reunir esporte, história e solidariedade em um só evento. A corrida de 7 km começará na Avenida Rebouças,729 - Zona 10, em frente à Ingatubos, e terminará na Hórus Cervejaria, onde todos os participantes serão recebidos com um chope. Durante a prova, os corredores poderão ganhar mais de 150 troféus exclusivos feitos com madeira da antiga Catedral de Maringá, além de medalhas personalizadas. Todo o valor arrecadado com as inscrições será destinado à modernização da ANPR (Associação Norte Paranaense de Reabilitação) e a outros projetos sociais na cidade. O lote promocional de R\$ 59 esgotou em apenas 40 minutos. As inscrições continuam disponíveis com valores de R\$ 79,00, R\$ 89,00 e R\$ 99,00, dependendo da disponibilidade.',
    },
  ];

  // Lista que será exibida na tela
  List<Map<String, String>> _eventosFiltrados = [];

  @override
  void initState() {
    super.initState();
    // Inicializa a lista filtrada com todos os eventos
    _eventosFiltrados = _eventos;
  }

  void _filtrarEventos(String query) {
    // Lista temporária para os resultados
    final List<Map<String, String>> resultados = [];

    if (query.isEmpty) {
      // Se a pesquisa estiver vazia, exibe todos os eventos
      resultados.addAll(_eventos);
    } else {
      // Filtra a lista original
      resultados.addAll(
        _eventos.where(
          (evento) =>
              evento['nomeEvento']!.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }

    setState(() {
      // Atualiza o estado com os resultados da pesquisa
      _eventosFiltrados = resultados;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Barra de pesquisa
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            onChanged: _filtrarEventos, // Chama a função de filtragem
            decoration: const InputDecoration(
              labelText: 'Pesquisar evento...',
              hintText: 'Digite o nome do evento',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(25.0)),
              ),
            ),
          ),
        ),
        // Lista de eventos filtrada
        Expanded(
          child: ListView.builder(
            itemCount: _eventosFiltrados.length,
            itemBuilder: (context, index) {
              final evento = _eventosFiltrados[index];

              return EventoCard(
                foto: evento['foto']!,
                nomeEvento: evento['nomeEvento']!,
                endereco: evento['endereco']!,
                data: evento['data']!,
                descricao: evento['descricao']!,
              );
            },
          ),
        ),
      ],
    );
  }
}
