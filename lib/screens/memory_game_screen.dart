import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import '../models/card_model.dart';

class MemoryGameScreen extends StatefulWidget {
  const MemoryGameScreen({super.key});

  @override
  State<MemoryGameScreen> createState() => _MemoryGameScreenState();
}

class _MemoryGameScreenState extends State<MemoryGameScreen> {

  List<CardModel> cards = [];

  CardModel? firstCard;
  CardModel? secondCard;

  int attempts = 0;
  int matches = 0;

  final List<String> emojis = [
    "🍎",
    "🍌",
    "🍇",
    "🍉",
    "🍒",
    "🍍",
    "🥝",
    "🍑"
  ];

  @override
  void initState() {
    super.initState();
    startGame();
  }

  void startGame() {
    matches = 0;
    attempts = 0;

    List<String> values = [...emojis, ...emojis];

    values.shuffle(Random());

    cards = values
        .map((value) => CardModel(value: value))
        .toList();

    setState(() {});
  }

  void flipCard(CardModel card) {

    if (card.isFlipped || card.isMatched) {
      return;
    }

    if (secondCard != null) {
      return;
    }

    setState(() {
      card.isFlipped = true;
    });

    if (firstCard == null) {
      firstCard = card;
      return;
    }

    secondCard = card;
    attempts++;

    if (firstCard!.value == secondCard!.value) {

      firstCard!.isMatched = true;
      secondCard!.isMatched = true;

      matches++;

      firstCard = null;
      secondCard = null;

      if (matches == emojis.length) {
        showVictoryDialog();
      }

    } else {

      Timer(const Duration(seconds: 1), () {

        setState(() {
          firstCard!.isFlipped = false;
          secondCard!.isFlipped = false;
        });

        firstCard = null;
        secondCard = null;
      });
    }

    setState(() {});
  }

  void showVictoryDialog() {

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Parabéns! 🎉"),
        content: Text(
          "Você venceu em $attempts tentativas!",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              startGame();
            },
            child: const Text("Jogar Novamente"),
          )
        ],
      ),
    );
  }

  Widget buildCard(CardModel card) {

    return GestureDetector(
      onTap: () => flipCard(card),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        decoration: BoxDecoration(
          color: card.isFlipped || card.isMatched
              ? Colors.white
              : Colors.blue,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black12),
        ),
        child: Center(
          child: Text(
            card.isFlipped || card.isMatched
                ? card.value
                : "?",
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Jogo da Memória"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          const SizedBox(height: 10),

          Text(
            "Tentativas: $attempts",
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                itemCount: cards.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (_, index) {
                  return buildCard(cards[index]);
                },
              ),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: startGame,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}