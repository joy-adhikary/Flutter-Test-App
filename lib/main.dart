import 'package:flutter/material.dart';
import 'game.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.all(8.0),
              color: Colors.cyan,
              child: Text('Wordle'),
            ),
          ),
        ),
        body: Align(alignment: Alignment.center, child: GamePage()),
      ),
    );
  }
}

class Tile extends StatelessWidget {
  const Tile(this.letter, this.hitType, {super.key});

  final String letter;
  final HitType hitType;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        color: switch (hitType) {
          HitType.hit => Colors.green,
          HitType.partial => Colors.yellow,
          HitType.miss => Colors.grey,
          _ => Colors.white,
        },
      ),
      child: Center(
        child: Text(
          letter.toUpperCase(),
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}

class GamePage extends StatelessWidget {
  GamePage({super.key});
  // This object is part of the game.dart file.
  // It manages wordle logic, and is outside the scope of this tutorial.
  final Game _game = Game();

  @override
  Widget build(BuildContext context) {
    // TODO: Replace with screen contents
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 0.8,
        children: [
          for (var guess in _game.guesses)
            Row(
              spacing: 0.8,
              children: [
                for (var letter in guess) Tile(letter.char, letter.type),
              ],
            ),
          SizedBox(
            width: 400,
            height: 100,
            child: GuessInput(
              onGuessSubmit: (String guess) {
                print('Printing guess: $guess');
              },
            ),
          ),
        ],
      ),
    );
  }
}

class GuessInput extends StatelessWidget {
  GuessInput({super.key, required this.onGuessSubmit});

  // final member of the GuessInput widget, which is a callback function that takes a String argument.
  final void Function(String) onGuessSubmit;

  // text controller to control text field input, clear, and access the current value of the text field.
  final TextEditingController _textController = TextEditingController();

  // to remove and invoce input keyboard when the widget is built and destroyed, respectively.
  final FocusNode _focusNode = FocusNode();

  void _onTextSubmit() {
    onGuessSubmit(_textController.text.trim());
    _textController.clear();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // expanded widget to make the text field take up all available horizontal space
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              maxLength: 5,
              autofocus: true,
              focusNode: _focusNode,
              controller: _textController,
              decoration: const InputDecoration(
                hintText: 'Enter your guess...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                ),
              ),
              onSubmitted: (String value) {
                _onTextSubmit();
              },
            ),
          ),
        ),
        IconButton(
          padding: EdgeInsets.zero,
          highlightColor: Color.fromARGB(0, 240, 7, 186),
          onPressed: () {
            _onTextSubmit();
          },
          icon: Icon(Icons.arrow_circle_up),
        ),
      ],
    );
  }
}
