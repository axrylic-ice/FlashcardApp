import 'package:flutter/material.dart';
import 'Pages/loading.dart';
import 'Pages/edit.dart';
import 'Pages/home.dart';
import 'Pages/quiz.dart';
import 'Pages/flashcards.dart';

dynamic ind;

void main() => runApp(MaterialApp(
      initialRoute: 'home',
      routes: {
        '/': (context) => const Loading(),
        '/home': (context) => const Home(),
        '/edit': (context) => const Edit(),
        '/flashcards': (context) => const Flashcards(),
        '/quiz': (context) => const Quiz(),
      },
    ));
