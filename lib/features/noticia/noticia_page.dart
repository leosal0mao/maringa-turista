import 'package:flutter/material.dart';
import 'package:maringa_turista/core/constants/app_colors.dart';
import 'package:maringa_turista/widgets/noticia_card.dart';

class NoticiaPage extends StatefulWidget {
  const NoticiaPage({super.key});

  @override
  State<NoticiaPage> createState() => _NoticiaPageState();
}

class _NoticiaPageState extends State<NoticiaPage> {
  final List<Map<String, String>> _noticias = [
    {
      'imageUrl':
          'https://noticias.maringa.com/storage/noticias/R7aqn-o-agente-secreto-sera-representante-do-brasil-na-disputa-por-uma-indicacao-no-oscar-2026.webp',
      'category': 'CINEMA',
      'title':
          '‘O Agente Secreto’ será o representante do Brasil na disputa por uma indicação ao Oscar 2026',
      'texto':
          'O filme ‘O Agente Secreto’ foi escolhido pela Academia Brasileira de Cinema como o representante do Brasil no Oscar 2026, para a disputa da categoria de Melhor Filme Internacional. A decisão foi anunciada nesta segunda-feira (15). Os outros filmes que estavam na lista dos pré-selecionados eram ‘Baby’, de Marcelo Caetano; ‘Kasa Branca’, de Luciano Vidigal; ‘Manas’, de Marianna Brennand; ‘O Último Azul’, de Gabriel Mascaro e ‘Oeste Outra Vez’, de Erico Rassi. A escolha não significa que o longa será automaticamente indicado. Cada país indica uma produção e, a partir da lista de representantes mundiais, a Academy of Motion Pictures Arts and Sciences, responsável pela premiação, faz uma pré-seleção de filmes que poderão concorrer na categoria. Dirigido por Kleber Mendonça Filho (‘Aquarius’, ‘Bacurau’), o longa se passa em 1977, durante a ditadura. Marcelo, interpretado por Wagner Moura, é um professor que tenta recomeçar a vida no Recife, em meio aos perigos do regime militar. O longa estreou com sucesso no Festival de Cannes, em maio deste ano, onde conquistou dois prêmios (Melhor Ator para Wagner Moura e Melhor Diretor para Kleber Mendonça Filho), mas também passou por outros festivais importantes da indústria cinematográfica, como Telluride e Toronto, e tem sido elogiado pela crítica. ‘O Agente Secreto’ estreia no Brasil em 6 de novembro. Já a cerimônia do Oscar está marcada para 15 de março de 2026.',
      //https://noticias.maringa.com/30453/o-agente-secreto-sera-o-representante-do-brasil-na-disputa-por-uma-indicacao-ao-oscar-2026
    },
    {
      'imageUrl':
          'https://noticias.maringa.com/storage/noticias/a79JQ-prefeitura-de-maringa-abre-inscricoes-para-5-show-de-talentos-de-aposentados-e-pensionistas.webp',
      'category': 'CULTURA',
      'title':
          'Prefeitura de Maringá abre inscrições para 5ª Show de Talentos de aposentados e pensionistas',
      'texto':
          'A Prefeitura de Maringá, por meio da Maringá Previdência, abriu as inscrições para a quinta edição do Show de Talentos. O evento é destinado a aposentados e pensionistas, com objetivo de valorizar talentos, além de promover momentos de integração. As apresentações do Show de Talentos serão em 16 de outubro, às 19h, no auditório da Sicredi Dexis, com música, dança e instrumentais. Os aposentados e pensionistas devem realizar as inscrições para o evento por meio do telefone (44) 3220-7730 ou pelo WhatsApp (44) 99922-9736.',

      //https://noticias.maringa.com/30440/prefeitura-de-maringa-abre-inscricoes-para-5-show-de-talentos-de-aposentados-e-pensionistas
    },
    {
      'imageUrl':
          'https://noticias.maringa.com/storage/noticias/viRG7-a-sogra-perfeita-2-demon-slayer-e-sonhar-com-leoes-estreiam-nesta-quinta-11-em-maringa.webp',
      'category': 'CINEMA',
      'title':
          'A Sogra Perfeita 2, Demon Slayer e Sonhar com Leões estreiam nesta quinta (11), em Maringá',
      'texto':
          'Nesta quinta-feira (11), os cinemas de Maringá recebem três estreias: a comédia nacional ‘A Sogra Perfeita 2’, o anime ‘Demon Slayer: Kimetsu No Yaiba - Castelo Infinito’ e ‘Sonhar com Leões’, longa estrelado por Denise Fraga. ',

      //https://noticias.maringa.com/30426/a-sogra-perfeita-2-demon-slayer-e-sonhar-com-leoes-estreiam-nesta-quinta-11-em-maringa
    },
    {
      'imageUrl':
          'https://noticias.maringa.com/storage/noticias/oVLtN-ruma-lab-abre-inscricoes-para-11-oficinas-gratuitas-de-artes-visuais-veja-opcoes.webp',
      'category': 'ARTES',
      'title':
          'Ruma Lab abre inscrições para 11 oficinas gratuitas de artes visuais; veja opções',
      'texto':
          'stão abertas as inscrições para as 11 oficinas do Ruma Lab – Laboratório de Sobreposições das Artes Visuais, Design, Artes Gráficas e Audiovisual, projeto formativo de Maringá. As oficinas acontecerão entre os dias 29 de setembro e 5 de outubro, sempre de forma gratuita. Todas as atividades terão tradução simultânea em Língua Brasileira de Sinais (Libras). A programação inclui mais de 100 horas de oficinas, com atividades para jovens, adultos e crianças e exposição dos resultados das oficinas. Com um compromisso de inclusão, o Ruma Lab reserva 20% das vagas para pessoas LGBTQIA+, negras e com deficiência, além de 10% para beneficiários de programas sociais. Idealizado por Felipe de Moraes (Momo), Lua Specian e Pedro Marques, o Ruma Lab tem como objetivo principal descentralizar e democratizar o acesso à cultura e estimular a criação artística coletiva. Viabilizado com recursos da Lei Aldir Blanc, inscrito na categoria “Ações Educativas para a Cultura”, o projeto propõe uma imersão em diferentes linguagens visuais, utilizando metodologias acessíveis, afetivas e colaborativas.',

      //https://noticias.maringa.com/30416/ruma-lab-abre-inscricoes-para-11-oficinas-gratuitas-de-artes-visuais-veja-opcoes
    },
  ];

  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85);
    _pageController.addListener(() {
      int next = _pageController.page!.round();
      if (_currentPage != next) {
        setState(() {
          _currentPage = next;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildIndicator(int index) {
    return Container(
      width: 8.0,
      height: 8.0,
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _currentPage == index ? AppColors.terciaria : Colors.white60,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        // Imagem de fundo com transição
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: Container(
            key: ValueKey<String>(_noticias[_currentPage]['imageUrl']!),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(_noticias[_currentPage]['imageUrl']!),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.6),
                  BlendMode.darken,
                ),
              ),
            ),
          ),
        ),

        // Conteúdo da página com a lista de notícias
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Carrossel de notícias
            SizedBox(
              height: 250,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _noticias.length,
                itemBuilder: (context, index) {
                  final noticia = _noticias[index];
                  return NoticiaCard(
                    imageUrl: noticia['imageUrl']!,
                    categoria: noticia['category']!,
                    titulo: noticia['title']!,
                    texto: noticia['texto']!,
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Indicadores de bolinhas
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _noticias.length,
                (index) => _buildIndicator(index),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ],
    );
  }
}
