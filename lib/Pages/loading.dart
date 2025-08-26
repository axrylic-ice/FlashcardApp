import 'package:flutter/material.dart';
import 'package:myapp/Pages/home.dart';



class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  void delay() {
    Future.delayed(
        const Duration(seconds: 3),
        () => Navigator.of(context).pushReplacement(MaterialPageRoute(
              builder: (_) => const Home(),
            )));
  }

  @override
  Widget build(BuildContext context) {
    delay();
    return Scaffold(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        body: Container(
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(
                      'Assets/loading.jpg',
                    ),
                    fit: BoxFit.cover))));
  }
}
