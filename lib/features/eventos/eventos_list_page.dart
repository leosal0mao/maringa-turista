import 'package:flutter/material.dart';
import 'package:maringa_turista/widgets/ponto_turistico_card.dart';

class EventosListPage extends StatelessWidget {
  const EventosListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) {
        return PontoTuristicoCard(
          foto: 'aaa',
          localizacao: 'aaa',
          preco: 'aaaa',
        );
      },
    );
  }
}
