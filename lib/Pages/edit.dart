import 'package:flutter/material.dart';
import 'flashcarddata.dart';

dynamic k;
dynamic nukm;
void lod() async {
  await Future.delayed(const Duration(seconds: 1));
  nukm = flashcardquestion.length;
}

class Edit extends StatefulWidget {
  const Edit({super.key});

  @override
  State<Edit> createState() => _EditState();
}

class _EditState extends State<Edit> {
  List<String> num = [];
  dynamic string;
  List<String> trick = [];
  List<String> nxt = [];
  @override
  Widget build(BuildContext context) {
    lod();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        actions: [
          IconButton(
              onPressed: () {
                Navigator.of(context).pushNamed('/home');
                flashcardData.add(string);
                k = flashcardData.length - 1;
                flashcardquestion[k] = num;
                flashcardTrick[k] = trick;
                flashcardAnswer[k] = nxt;
              },
              icon: const Icon(Icons.check))
        ],
        backgroundColor: const Color.fromRGBO(241, 241, 37, 1),
        title: const Text(
          "New Flashcard",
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
            topLeft: Radius.circular(77),
            topRight: Radius.circular(77),
          ),
        ),
        elevation: 10,
      ),
      body: SafeArea(
        child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('Assets/backg.jpg'), fit: BoxFit.fill),
            ),
            child: Column(children: <Widget>[
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("NAME:  ",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Container(
                    width: 242,
                    height: 33,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(60),
                      color: const Color.fromRGBO(240, 236, 236, 1),
                    ),
                    child: TextFormField(
                        onFieldSubmitted: (value) {
                          string = value;
                        },
                        style: const TextStyle(fontSize: 20),
                        decoration: InputDecoration(
                            contentPadding:
                                const EdgeInsets.fromLTRB(13, 2, 13, 4),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(60)))),
                  )
                ],
              ),
              Center(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(0, 15, 0, 0),
                  width: 320,
                  height: 285,
                  child: RefreshIndicator(
                    onRefresh: _handleRefresh,
                    child: ListView.separated(
                        separatorBuilder: (context, index) {
                          return const SizedBox(
                            height: 20,
                          );
                        },
                        shrinkWrap: true,
                        itemCount: flashcardquestion[nukm].length,
                        itemBuilder: (context, index) {
                          return ConstrainedBox(
                            constraints: const BoxConstraints(minHeight: 250),
                            child: Container(
                              width: 320,
                              height: 250,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(11),
                                color: const Color.fromARGB(198, 246, 233, 233),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Expanded(
                                        flex: 10,
                                        child: Center(
                                          child: Text(
                                            "Question",
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: IconButton(
                                          onPressed: () {
                                            setState(() {
                                              _handleRefresh();
                                              flashcardquestion[0].removeAt(index);
                                              flashcardTrick[0][index].remove;
                                              flashcardAnswer[0][index].remove;
                                              num.removeAt(index);
                                              trick.removeAt(index);
                                              
                                            });
                                          },
                                          icon: const Icon(
                                              Icons.delete_forever_rounded),
                                          iconSize: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Container(
                                    width: 242,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(60),
                                      color: const Color.fromRGBO(
                                          240, 236, 236, 1),
                                    ),
                                    child: TextFormField(
                                        onFieldSubmitted: (value) {
                                          num[index] = value;
                                        },
                                        style: const TextStyle(fontSize: 20),
                                        decoration: InputDecoration(
                                            contentPadding:
                                                const EdgeInsets.fromLTRB(
                                                    13, 2, 13, 4),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        60)))),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Text(
                                    "Answer",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Container(
                                    width: 242,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(60),
                                      color: const Color.fromRGBO(
                                          240, 236, 236, 1),
                                    ),
                                    child: TextFormField(
                                        onFieldSubmitted: (value) {
                                          nxt[index] = value;
                                        },
                                        style: const TextStyle(fontSize: 20),
                                        decoration: InputDecoration(
                                            contentPadding:
                                                const EdgeInsets.fromLTRB(
                                                    13, 2, 13, 4),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        60)))),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Text(
                                    "Trick",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Container(
                                    width: 242,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(60),
                                      color: const Color.fromRGBO(
                                          240, 236, 236, 1),
                                    ),
                                    child: TextFormField(
                                        onFieldSubmitted: (value) {
                                          trick[index] = value;
                                        },
                                        style: const TextStyle(fontSize: 20),
                                        decoration: InputDecoration(
                                            contentPadding:
                                                const EdgeInsets.fromLTRB(
                                                    13, 2, 13, 4),
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        60)))),
                                  )
                                ],
                              ),
                            ),
                          );
                        }),
                  ),
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    lod();
                    flashcardquestion[nukm].add(" ");
                    lod();
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                ),
                child: const Text("ADD"),
              ),
              const SizedBox(
                width: 320,
                child: Text(
                  "NOTE: Questions should be precise with only one answer. Advisably having answesrs thare are“TRUE” or “FALSE”. Let both answer and trick be similar so as to increaes the efficiency of the flashcards",
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(128, 117, 117, 1)),
                ),
              )
            ])),
      ),
    );
  }

  Future<void> _handleRefresh() async {
    // Simulate network fetch or database query
    await Future.delayed(const Duration(seconds: 1));
    // Update the list of items and refresh the UI
    setState(() {
      flashcardquestion[nukm];
    });
  }
}
