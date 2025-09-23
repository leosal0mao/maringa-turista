import 'package:flutter/material.dart';
import 'package:maringa_turista/widgets/ponto_turistico_card.dart';

class PontosTuristicosListPage extends StatefulWidget {
  const PontosTuristicosListPage({super.key});

  @override
  State<PontosTuristicosListPage> createState() =>
      _PontosTuristicosListPageState();
}

class _PontosTuristicosListPageState extends State<PontosTuristicosListPage> {
  // Lista original de pontos turísticos (imutável)
  final List<Map<String, String>> _pontosTuristicos = const [
    {
      'foto':
          'https://assets.ofertorio.com/39/f83ec09569dba2fc911bb94d7486be75.jpg',
      'localizacao': 'Catedral de Maringá',
      'preco': 'R\$ 0.00',
      'endereco': 'Praça da Catedral, s/n - Zona 02',
      'descricao':
          'A Catedral Basílica Menor de Nossa Senhora da Glória, em Maringá, é um monumento icônico da cidade, conhecida por sua arquitetura moderna em forma cônica, que foi inspirada em "spoutiniks" (Sputnik) e atinge 124 metros de altura. Construída entre 1959 e 1972, a catedral é a mais alta da América Latina e abriga vitrais de 16 painéis. Em seu interior, encontra-se uma cripta subterrânea, onde repousam os restos mortais de Dom Jaime, o primeiro arcebispo de Maringá.',
    },
    {
      'foto':
          'https://www.viajali.com.br/wp-content/uploads/2023/04/parque-do-inga-0.jpg',
      'localizacao': 'Parque do Ingá',
      'preco': 'R\$ 10.00',
      'endereco': 'Av. São Paulo, 1086 - Zona 01',
      'descricao':
          'No parque do ingá ocorre uma série de atividades, tanto científica quanto recreativa e educacional. Durante todo o ano, alunos do curso de Ciências Biológicas e áreas correlatas da Universidade Estadual de Maringá (UEM) e outras universidades da região, realizam monitoramento de educação ambiental, orientando visitantes de todo Brasil e ensinando sobre a grande biodiversidade do local',
    },
    {
      'foto':
          'https://goldeninga.com.br/painel-cms/assets/uploads/upload_cad_turismo/item_20/cad_turismo_24f82bcec60bf392f6470f1855f45aa91.jpg',
      'localizacao': 'Teatro Calil Haddad',
      'preco': 'R\$ 20.00',
      'endereco': 'Av. Dr. Luiz Teixeira Mendes, 2500',
      'descricao':
          'O Teatro Calil Haddad, em Maringá, é o maior teatro do norte do Paraná, inaugurado em 1996, com capacidade para 759 pessoas e uma área construída de 7.836,95 m². Projetado pelos arquitetos Gilmar Ferdinandi e Maria Cristina Bittencourt, o espaço possui um palco em formato italiano e abriga o Museu de História e Arte Hélenton Borba Côrtes, além da Divisão de Patrimônio Histórico e Cultural. Sua estrutura conta com um fosso para orquestras, camarins e outros espaços de apoio, sendo um centro cultural de grande importância para a região',
    },
    {
      'foto':
          'https://www.viajali.com.br/wp-content/uploads/2023/04/mercadao-de-maringa-0.jpg',
      'localizacao': 'Mercadão Municipal',
      'preco': 'R\$ 0.00',
      'endereco': 'Av. Prudente de Morais - Zona 7',
      'descricao':
          'Inaugurado em Outubro de 2009, o Mercadão de Maringá se tornou um local de compra e lazer para os maringaenses e visitantes, sendo parada obrigatória para quem aprecia passar bons momentos e se encantar com os aromas, temperos e sabores que exalam de cada corredor.',
    },
  ];

  // Lista que será exibida na UI
  List<Map<String, String>> _pontosFiltrados = [];

  @override
  void initState() {
    super.initState();
    // Inicializa a lista filtrada com todos os pontos turísticos
    _pontosFiltrados = _pontosTuristicos;
  }

  void _filtrarPontos(String query) {
    // Lista temporária para os resultados
    final List<Map<String, String>> resultados = [];

    if (query.isEmpty) {
      // Se a pesquisa estiver vazia, exibe a lista completa
      resultados.addAll(_pontosTuristicos);
    } else {
      // Filtra a lista original
      resultados.addAll(
        _pontosTuristicos.where(
          (ponto) =>
              ponto['localizacao']!.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }

    setState(() {
      // Atualiza o estado para reconstruir a UI
      _pontosFiltrados = resultados;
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
            onChanged: _filtrarPontos,
            decoration: const InputDecoration(
              labelText: 'Pesquisar ponto turístico...',
              hintText: 'Digite o nome do local',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(25.0)),
              ),
            ),
          ),
        ),
        // Lista de pontos turísticos filtrada
        Expanded(
          child: ListView.builder(
            itemCount: _pontosFiltrados.length,
            itemBuilder: (context, index) {
              final ponto = _pontosFiltrados[index];

              return PontoTuristicoCard(
                foto: ponto['foto']!,
                localizacao: ponto['localizacao']!,
                preco: ponto['preco']!,
                endereco: ponto['endereco']!,
                descricao: ponto['descricao']!,
              );
            },
          ),
        ),
      ],
    );
  }
}
