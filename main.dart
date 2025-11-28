import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  _MainAppState createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final _tarefaController = TextEditingController();

  List<String> lista = ["lavar a louça", "varrer a casa"];


  addTarefa(String tarefa) {
    setState(() {
      if (tarefa.isNotEmpty) {
        lista.add(tarefa);
      }
    });
  }


  removeTarefa(int index) {
    setState(() {
      lista.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Prova'),
          backgroundColor: Colors.blue,
        ),
        body: Container(
          margin: const EdgeInsets.all(10),
          child: Card(
            elevation: 20,
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        TextField(
                          controller: _tarefaController, 
                          decoration: const InputDecoration(
                            hintText: 'Digite sua nova tarefa',
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            addTarefa(_tarefaController.text);
                            _tarefaController.clear();
                          }, 
                          child: const Text("Salvar"),
                        ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          itemCount: lista.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(lista[index]),
                              trailing: IconButton(
                                onPressed: () {
                                  removeTarefa(index);
                                },
                                icon: const Icon(Icons.close),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
