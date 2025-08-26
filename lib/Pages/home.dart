import 'package:flutter/material.dart';
import 'flashcarddata.dart';
import 'package:myapp/main.dart';

dynamic dn = 0;
dynamic k;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(217, 217, 84, 1),
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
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
          margin: const EdgeInsets.fromLTRB(20, 10, 20, 10),
          color: const Color.fromRGBO(217, 217, 84, 1),
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: flashcardData.length,
            separatorBuilder: (context, index) {
              return const SizedBox(
                height: 10,
              );
            },
            itemBuilder: (context, index) {
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                  backgroundColor: const Color.fromRGBO(226, 226, 18, 1),
                ),
                onPressed: () {
                  ind = index;
                  Navigator.of(context).pushNamed('/flashcards');
                },
                child: Row(
                  children: [
                    Expanded(
                      flex: 15,
                      child: Text(
                        flashcardData[index],
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'Delete') {
                            setState(() {
                              flashcardData.removeAt(index);
                            });
                          } else if (value == 'Edit') {
                            k = index;
                            Navigator.of(context).pushNamed('/edit');
                          }
                        },
                        itemBuilder: (BuildContext context) => [
                          const PopupMenuItem(
                            value: 'Delete',
                            child: Row(
                              children: [
                                Icon(Icons.delete_forever_rounded),
                                SizedBox(width: 10),
                                Text('Delete'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'Edit',
                            child: Row(
                              children: [
                                Icon(Icons.edit),
                                SizedBox(width: 10),
                                Text('Edit'),
                              ],
                            ),
                          ),
                        ],
                        icon: const Icon(Icons.more_vert_rounded),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          flashcardquestion.add([]);
          Navigator.of(context).pushNamed('/edit');
        },
        backgroundColor: const Color.fromRGBO(255, 255, 4, 1),
        shape: const CircleBorder(),
        elevation: 10,
        child: const Icon(
          Icons.add,
          color: Color.fromRGBO(0, 0, 0, 1),
          size: 40,
        ),
      ),
    );
  }
}
