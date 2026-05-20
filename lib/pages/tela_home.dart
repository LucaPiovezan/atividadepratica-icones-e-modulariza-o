import 'package:flutter/material.dart';
import '../widgets/card_icones.dart';

class TelaHome extends StatefulWidget {
  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {
  String mensagem = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Jacó e o Anjo'),
      ),
      body: ListView(
        padding: EdgeInsets.only(top: 16, bottom: 24),
        children: [
          if (mensagem.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                mensagem,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD4A853),
                ),
                textAlign: TextAlign.center,
              ),
            ),
          CardIcone(
            icone: Icons.person,
            titulo: 'Jacó',
            descricao: 'Patriarca bíblico, filho de Isaque e Rebeca.',
            textoBotao: 'Ver mais',
            cor: Colors.indigo,
            onBotaoPressed: () {
              setState(() {
                mensagem = 'Você clicou em Jacó';
              });
            },
          ),
          CardIcone(
            icone: Icons.nightlight_round,
            titulo: 'A Luta',
            descricao: 'Durante a noite, Jacó lutou com um ser misterioso até o amanhecer.',
            textoBotao: 'Ver mais',
            cor: Colors.deepPurple,
            onBotaoPressed: () {
              setState(() {
                mensagem = 'Você clicou em A Luta';
              });
            },
          ),
          CardIcone(
            icone: Icons.bolt,
            titulo: 'O Anjo',
            descricao: 'O ser com quem Jacó lutou é considerado um anjo ou uma manifestação de Deus.',
            textoBotao: 'Ver mais',
            cor: Colors.amber,
            onBotaoPressed: () {
              setState(() {
                mensagem = 'Você clicou em O Anjo';
              });
            },
          ),
          CardIcone(
            icone: Icons.star,
            titulo: 'Israel',
            descricao: 'Após a luta, Jacó recebeu o nome de Israel, que significa "o que lutou com Deus".',
            textoBotao: 'Ver mais',
            cor: Colors.orange,
            onBotaoPressed: () {
              setState(() {
                mensagem = 'Você clicou em Israel';
              });
            },
          ),
          CardIcone(
            icone: Icons.place,
            titulo: 'Penuel',
            descricao: 'O lugar da luta foi chamado de Penuel, pois Jacó disse ter visto a face de Deus.',
            textoBotao: 'Ver mais',
            cor: Colors.teal,
            onBotaoPressed: () {
              setState(() {
                mensagem = 'Você clicou em Penuel';
              });
            },
          ),
          CardIcone(
            icone: Icons.favorite,
            titulo: 'A Bênção',
            descricao: 'Jacó pediu uma bênção ao ser e não o deixou ir antes de recebê-la.',
            textoBotao: 'Ver mais',
            cor: Colors.red,
            onBotaoPressed: () {
              setState(() {
                mensagem = 'Você clicou em A Bênção';
              });
            },
          ),
        ],
      ),
    );
  }
}