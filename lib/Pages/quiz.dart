import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';
import '../main.dart';
import 'flashcarddata.dart';

// Example data for flashcards

dynamic start; // Tracks the current question
//dynamic ind; // Tracks the current set of questions

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  GlobalKey<FlipCardState> cardKey = GlobalKey<FlipCardState>();

  Future<void> _showMyDialog(int score) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Score'),
          content: Text("Your score: $score"),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromRGBO(241, 241, 37, 1),
        title: const Text(
          "Flashcards",
          style: TextStyle(
            color: Color.fromRGBO(0, 0, 0, 1),
            fontSize: 32,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(77),
            bottomRight: Radius.circular(77),
          ),
        ),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.fromLTRB(0, 50, 0, 0),
          child: Column(
            children: [
              FlipCard(
                fill: Fill.fillBack,
                key: cardKey,
                flipOnTouch: false,
                direction: FlipDirection.HORIZONTAL,
                speed: 1000,
                side: CardSide.FRONT,
                front: Container(
                  color: const Color.fromRGBO(240, 236, 236, 1),
                  child: SizedBox(
                    height: 320,
                    width: 350,
                    child: Column(
                      children: [
                        Text(
                          "${start + 1}/${flashcardquestion[ind].length}",
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        SizedBox(
                          width: 300,
                         // height: 170,
                          child: Text("${flashcardquestion[ind][start]}"),
                        ),
                        const SizedBox(height: 20),
                        // Displaying answer and trick options as buttons
                        Expanded(child: Row(children:[..._generateOptionButtons(ind, start),])),
                      ],
                    ),
                  ),
                ),
                back: Container(
                  color: const Color.fromRGBO(240, 236, 236, 1),
                  child: Center(
                    child: Column(
                      children: [
                        const SizedBox(height: 120),
                        Text(
                          "Correct Answer: ${flashcardAnswer[ind][start]}",
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 80),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              if (start + 1 == flashcardquestion[ind].length) {
                                _showMyDialog(correct[ind]);
                                Navigator.of(context).pushNamed('/flashcards');
                              }

                              if (start + 1 < flashcardquestion[ind].length) {
                                start += 1;
                                cardKey.currentState!.toggleCard();
                              }
                            });
                          },
                          child: const Text("Next"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Generate option buttons from answers and tricks
  List<Widget> _generateOptionButtons(int ind, int start) {
    // Combine answers and tricks into a single list and shuffle them
    List<String> options = [flashcardAnswer[ind][start], flashcardTrick[ind][start]]
      ..shuffle();

    return options.map((option) {
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(
            
            onPressed: () {
              // Check if the selected option is correct
              bool isCorrect = option == flashcardAnswer[ind][start];
              setState(() {
                if (isCorrect) {
                  correct[ind]++;
                } else {
                  wrong[ind]++;
                }
                cardKey.currentState!.toggleCard();
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.yellow,
              minimumSize: const Size(30, 50),
            ),
            child: Text(option, style: const TextStyle(fontSize: 18)),
          ),
        ),
      );
    }).toList();
  }
}
