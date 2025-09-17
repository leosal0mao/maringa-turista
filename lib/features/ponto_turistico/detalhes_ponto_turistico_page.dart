import 'package:flutter/material.dart';
import 'package:maringa_turista/core/constants/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

class DetalhesPontoTuristicoPage extends StatelessWidget {
  final String foto;
  final String localizacao;
  final String preco;
  final String endereco;
  final String descricao;

  const DetalhesPontoTuristicoPage({
    super.key,
    required this.foto,
    required this.localizacao,
    required this.preco,
    required this.endereco,
    required this.descricao,
  });

  void _openGoogleMaps() async {
    final url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$localizacao',
    );
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            // O título da AppBar que vai aparecer e sumir
            flexibleSpace: FlexibleSpaceBar(
              // Este é o conteúdo que se expande e colapsa
              title: Text(
                localizacao,
                style: const TextStyle(
                  color: AppColors.branco,
                  fontWeight: FontWeight.bold,
                ),
              ),
              centerTitle: true,
              background: Hero(
                tag: foto,
                child: Image.network(foto, fit: BoxFit.cover),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Título e endereço (serão o topo da coluna rolada)
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Remover o título duplicado daqui, pois ele já está na AppBar
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              endereco,
                              style: const TextStyle(
                                fontSize: 20,
                                color: AppColors.secundaria,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: _openGoogleMaps,
                            icon: const Icon(Icons.map),
                            color: AppColors.secundaria,
                            iconSize: 40,
                            tooltip: 'Abrir no Google Maps',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Descrição e Curiosidades
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    descricao,
                    textAlign:
                        TextAlign.justify, // Alinha o texto para justificado
                    style: const TextStyle(fontSize: 16),
                  ),
                ),

                const SizedBox(height: 30),

                // Listagem de Eventos
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Próximos Eventos',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secundaria,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 200,
                        margin: const EdgeInsets.only(right: 15),
                        color: Colors.grey[200],
                        child: Center(child: Text('Evento ${index + 1}')),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
