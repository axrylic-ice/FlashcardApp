import 'package:flutter/material.dart';
import '../main.dart';
import 'flashcarddata.dart'; // Assuming this contains your flashcard data
import 'quiz.dart';
var dk = 0;

class Flashcards extends StatefulWidget {
  const Flashcards({super.key});

  @override
  State<Flashcards> createState() => _FlashcardsState();
}

class _FlashcardsState extends State<Flashcards> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed:(){},
         icon: const Icon(Icons.fork_left_rounded)),
        actions: [  
          IconButton(
            onPressed: () {
              // Add functionality for more options if needed
            },
            icon: const Icon(Icons.more_vert),
          ),
          IconButton(
            onPressed: () {
              // Navigate back
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.arrow_back),
          ),
        ],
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
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('Assets/backg.jpg'), // Ensure the path is correct
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            children: <Widget>[
              Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(55),
                  color: Colors.yellow,
                ),
                child: Center(
                  child: Text(
                    "${highest[ind]}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5),
              const Text("High Score"),
              const SizedBox(height: 10),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text("Question Total"),
                  SizedBox(width: 40),
                  Text("Correct"),
                  SizedBox(width: 40),
                  Text("Wrong"),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  _buildScoreBox(flashcardquestion[ind].length.toString()),
                  const SizedBox(width: 40),
                  _buildScoreBox(correct[ind].toString()),
                  const SizedBox(width: 40),
                  _buildScoreBox(wrong[ind].toString()),
                ],
              ),
              const SizedBox(height: 15),
              const Text("Last Attempt"),
              const SizedBox(height: 5),
              _buildScoreBox(lastAttempt[ind].toString()),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    start = 0;
                  });
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => const Quiz(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(13.0),
                  child: Text(
                    "START",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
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

  // Helper function to create score boxes
  Widget _buildScoreBox(String text) {
    return Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(55),
        color: Colors.yellow,
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
