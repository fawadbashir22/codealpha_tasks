import 'package:flutter/material.dart';
import 'package:flip_card/flip_card_controller.dart';
import '../models/flashcard_model.dart';
import '../widgets/flashcard_widget.dart';
import '../dialogs/flashcard_dialog.dart';

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  final FlipCardController _controller = FlipCardController();

  final List<Flashcard> _cards = [
    Flashcard("What is Flutter?", "A UI toolkit by Google"),
    Flashcard("Capital of Pakistan?", "Islamabad"),
  ];

  int currentIndex = 0;

  final questionController = TextEditingController();
  final answerController = TextEditingController();

  void resetCard() {
    if (_controller.state?.isFront == false) {
      _controller.toggleCard();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text("Flashcard Quiz"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.deepPurple,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addFlashcard,
        icon: const Icon(Icons.add),
        label: const Text("Add Card"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// PROGRESS INDICATOR
                Text(
                  "Card ${currentIndex + 1} of ${_cards.length}",
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),

                const SizedBox(height: 20),

                /// FLASHCARD
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 15,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: FlashcardWidget(
                    frontText: _cards[currentIndex].question,
                    backText: _cards[currentIndex].answer,
                    controller: _controller,
                  ),
                ),

                const SizedBox(height: 25),

                /// SHOW ANSWER BUTTON
                ElevatedButton.icon(
                  onPressed: () => _controller.toggleCard(),
                  icon: const Icon(Icons.lightbulb_outline),
                  label: const Text("Show Answer"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orangeAccent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                /// NAVIGATION BUTTONS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _navButton(
                      icon: Icons.chevron_left,
                      label: "Previous",
                      onPressed: prev,
                    ),
                    _navButton(
                      icon: Icons.chevron_right,
                      label: "Next",
                      onPressed: next,
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// EDIT / DELETE
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _actionIcon(
                      icon: Icons.edit,
                      color: Colors.amber,
                      onPressed: editFlashcard,
                    ),
                    const SizedBox(width: 25),
                    _actionIcon(
                      icon: Icons.delete,
                      color: Colors.redAccent,
                      onPressed: deleteFlashcard,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// BEAUTIFUL NAV BUTTON
  Widget _navButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.deepPurple,
        elevation: 4,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ),
    );
  }

  /// ACTION ICON
  Widget _actionIcon({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return CircleAvatar(
      radius: 24,
      backgroundColor: color,
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }

  void next() {
    setState(() {
      currentIndex = (currentIndex + 1) % _cards.length;
    });
    resetCard();
  }

  void prev() {
    setState(() {
      currentIndex = (currentIndex - 1 + _cards.length) % _cards.length;
    });
    resetCard();
  }

  void addFlashcard() {
    questionController.clear();
    answerController.clear();

    showDialog(
      context: context,
      builder: (_) => FlashcardDialog(
        title: "Add Flashcard",
        questionController: questionController,
        answerController: answerController,
        onSave: () {
          setState(() {
            _cards.add(
              Flashcard(questionController.text, answerController.text),
            );
            currentIndex = _cards.length - 1;
          });
          resetCard();
        },
      ),
    );
  }

  void editFlashcard() {
    questionController.text = _cards[currentIndex].question;
    answerController.text = _cards[currentIndex].answer;

    showDialog(
      context: context,
      builder: (_) => FlashcardDialog(
        title: "Edit Flashcard",
        questionController: questionController,
        answerController: answerController,
        onSave: () {
          setState(() {
            _cards[currentIndex] = Flashcard(
              questionController.text,
              answerController.text,
            );
          });
          resetCard();
        },
      ),
    );
  }

  void deleteFlashcard() {
    if (_cards.length == 1) return;

    setState(() {
      _cards.removeAt(currentIndex);
      currentIndex = currentIndex == 0 ? 0 : currentIndex - 1;
    });

    resetCard();
  }
}
