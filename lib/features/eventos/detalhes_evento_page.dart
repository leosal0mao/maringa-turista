// ponto_turistico_detail_page.dart
import 'package:flutter/material.dart';

class DetalhesEventoPage extends StatelessWidget {
  final String foto;
  final String nomeEvento;
  final String endereco;
  final String descricao;

  const DetalhesEventoPage({
    super.key,
    required this.foto,
    required this.nomeEvento,
    required this.endereco,
    required this.descricao,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(nomeEvento),
        backgroundColor: Colors.transparent,
        elevation: 0,
        // Altere a cor do ícone de voltar para combinar com a tela
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagem de destaque com Hero
            Hero(
              tag: foto, // A mesma tag usada no card de origem
              child: Image.network(
                foto,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            // Conteúdo da página
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Text(
                    nomeEvento,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  const SizedBox(height: 16),
                  const Text(
                    'Aqui virá uma descrição completa do ponto turístico, com mais detalhes sobre o local e suas atrações.',
                    style: TextStyle(fontSize: 16),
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
