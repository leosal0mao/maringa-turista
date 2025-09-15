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
      //https://noticias.maringa.com/30453/o-agente-secreto-sera-o-representante-do-brasil-na-disputa-por-uma-indicacao-ao-oscar-2026
    },
    {
      'imageUrl':
          'https://noticias.maringa.com/storage/noticias/a79JQ-prefeitura-de-maringa-abre-inscricoes-para-5-show-de-talentos-de-aposentados-e-pensionistas.webp',
      'category': 'CULTURA',
      'title':
          'Prefeitura de Maringá abre inscrições para 5ª Show de Talentos de aposentados e pensionistas',
      //https://noticias.maringa.com/30440/prefeitura-de-maringa-abre-inscricoes-para-5-show-de-talentos-de-aposentados-e-pensionistas
    },
    {
      'imageUrl':
          'https://noticias.maringa.com/storage/noticias/viRG7-a-sogra-perfeita-2-demon-slayer-e-sonhar-com-leoes-estreiam-nesta-quinta-11-em-maringa.webp',
      'category': 'CINEMA',
      'title':
          'A Sogra Perfeita 2, Demon Slayer e Sonhar com Leões estreiam nesta quinta (11), em Maringá',
      //https://noticias.maringa.com/30426/a-sogra-perfeita-2-demon-slayer-e-sonhar-com-leoes-estreiam-nesta-quinta-11-em-maringa
    },
    {
      'imageUrl':
          'https://noticias.maringa.com/storage/noticias/oVLtN-ruma-lab-abre-inscricoes-para-11-oficinas-gratuitas-de-artes-visuais-veja-opcoes.webp',
      'category': 'ARTES',
      'title':
          'Ruma Lab abre inscrições para 11 oficinas gratuitas de artes visuais; veja opções',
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
