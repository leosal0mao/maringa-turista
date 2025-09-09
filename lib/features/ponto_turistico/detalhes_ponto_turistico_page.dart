// ponto_turistico_detail_page.dart
import 'package:flutter/material.dart';

class DetalhesPontoTuristicoPage extends StatelessWidget {
  final String foto;
  final String localizacao;
  final String preco;

  const DetalhesPontoTuristicoPage({
    super.key,
    required this.foto,
    required this.localizacao,
    required this.preco,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(localizacao),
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
                    localizacao,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Preço: $preco',
                    style: const TextStyle(fontSize: 20, color: Colors.grey),
                  ),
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
