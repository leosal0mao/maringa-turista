// import 'package:flutter/material.dart';
// import 'package:maringa_turista/widgets/noticia_card.dart';

// class NoticiaPage extends StatelessWidget {
//   const NoticiaPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 250,
//       child: ListView(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         children: const [
//           NoticiaCard(
//             imageUrl:
//                 'https://images.unsplash.com/photo-1510525000000-000000000000?fit=crop&w=500', // Use sua imagem
//             category: 'SCIENCE',
//             title: 'Four ways to stop deforestation in the Amazon',
//           ),
//           NoticiaCard(
//             imageUrl:
//                 'https://images.unsplash.com/photo-1510525000000-000000000000?fit=crop&w=500', // Use sua imagem
//             category: 'CULTURE',
//             title: 'The crossroads of the largest library in the world',
//           ),
//           NoticiaCard(
//             imageUrl:
//                 'https://images.unsplash.com/photo-1510525000000-000000000000?fit=crop&w=500', // Use sua imagem
//             category: 'SOCIETY',
//             title: 'Another news title here',
//           ),
//           NoticiaCard(
//             imageUrl:
//                 'https://images.unsplash.com/photo-1510525000000-000000000000?fit=crop&w=500', // Use sua imagem
//             category: 'SOCIETY',
//             title: 'Another news title here',
//           ),
//         ],
//       ),
//     );
//   }
// }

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
          'https://blog.emania.com.br/wp-content/uploads/2015/09/papers.co-ma57-rainy-city-nature-22-wallpaper.jpg', // Substitua pelos seus links
      'category': 'SCIENCE',
      'title': 'Four ways to stop deforestation in the Amazon',
    },
    {
      'imageUrl':
          'https://dus6dayednven.cloudfront.net/app/uploads/2022/05/1-DSC00855-Editar_baja.jpg',
      'category': 'CULTURE',
      'title': 'The crossroads of the largest library in the world',
    },
    {
      'imageUrl':
          'https://blog.emania.com.br/wp-content/uploads/2015/09/papers.co-ma57-rainy-city-nature-22-wallpaper.jpg',
      'category': 'SOCIETY',
      'title': 'Another news title here',
    },
    {
      'imageUrl':
          'https://dus6dayednven.cloudfront.net/app/uploads/2022/05/1-DSC00855-Editar_baja.jpg',
      'category': 'SOCIETY',
      'title': 'Another news title here',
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
                    category: noticia['category']!,
                    title: noticia['title']!,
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
