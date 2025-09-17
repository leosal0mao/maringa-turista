// noticia_detail_page.dart
import 'package:flutter/material.dart';
import 'package:maringa_turista/core/constants/app_colors.dart';

class DetalhesNoticiaPage extends StatelessWidget {
  final String imageUrl;
  final String titulo;
  final String textoNoticia;

  const DetalhesNoticiaPage({
    super.key,
    required this.imageUrl,
    required this.titulo,
    required this.textoNoticia,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 2),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: imageUrl,
              child: Image.network(
                imageUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            // Conteúdo da notícia
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Text(
                    textAlign: TextAlign.justify,
                    titulo,
                    style: const TextStyle(
                      color: AppColors.secundaria,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    textoNoticia,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
