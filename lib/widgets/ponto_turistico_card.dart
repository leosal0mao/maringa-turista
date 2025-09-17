import 'package:flutter/material.dart';
import 'package:maringa_turista/core/constants/app_colors.dart';
import 'package:maringa_turista/features/ponto_turistico/detalhes_ponto_turistico_page.dart';
import 'package:maringa_turista/widgets/botao_favorito.dart';

class PontoTuristicoCard extends StatelessWidget {
  final String foto;
  final String localizacao;
  final String preco;
  final String endereco;
  final String descricao;

  const PontoTuristicoCard({
    super.key,
    required this.foto,
    required this.localizacao,
    required this.preco,
    required this.endereco,
    required this.descricao,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => DetalhesPontoTuristicoPage(
                foto: foto,
                localizacao: localizacao,
                preco: preco,
                endereco: endereco,
                descricao: descricao,
              ),
            ),
          );
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            alignment: Alignment.bottomLeft,
            children: [
              // Imagem de fundo
              Image.network(
                foto,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              // Gradiente para melhorar a legibilidade do texto
              Container(
                height: 250,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Colors.black54],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              // Informações principais (título, preço)
              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizacao,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          // Envolva o Text com Expanded
                          child: Text(
                            endereco,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            preco,
                            style: TextStyle(
                              color: AppColors.secundaria,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Informações do guia e botão de favorito no topo
              Positioned(
                top: 15,
                left: 15,
                right: 15,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [BotaoFavorito()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
