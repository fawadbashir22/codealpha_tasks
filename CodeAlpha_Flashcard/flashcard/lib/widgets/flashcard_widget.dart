import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flip_card/flip_card_controller.dart';

class FlashcardWidget extends StatelessWidget {
  final String frontText;
  final String backText;
  final FlipCardController controller;

  const FlashcardWidget({
    super.key,
    required this.frontText,
    required this.backText,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 220,
      child: FlipCard(
        controller: controller,
        flipOnTouch: false,
        front: _card(frontText),
        back: _card(backText),
      ),
    );
  }

  Widget _card(String text) {
    return Card(
      elevation: 4,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
