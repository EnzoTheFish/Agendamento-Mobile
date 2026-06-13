import 'package:flutter/material.dart';
import 'package:mobile_agenda/agendamento.dart';
import 'agendamento_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agenda',
      theme: ThemeData(
        
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 241, 0, 181)),
      ),
      home: const MyHomePage(title: 'Agenda Celular'), 

      
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  
  final String title;
  


  @override
  State<MyHomePage> createState() => _MyHomePageState();
  
}

class _MyHomePageState extends State<MyHomePage> {


  Future<void> novoAgendamento() async {
  final Agendamentos? novo = await showDialog<Agendamentos>(
    context: context,
    builder: (context) {
      return const AgendamentoDialog();
    },
  );

  if (novo != null) {
    setState(() {
      agendamentos.add(novo);
    });
  }
}

  List<Agendamentos> agendamentos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: Icon(Icons.account_circle_sharp, size: 70,),
              accountName: Text("Teste"), 
              accountEmail: Text("teste@gmail.com")),
              ListTile(leading: Icon(Icons.home),title: Text("Inicio"),onTap: (){},),
              ListTile(leading: Icon(Icons.access_alarm),title: Text("Agendar"),onTap: (){},),
              Divider(),
              ListTile(leading: Icon(Icons.settings_outlined),title: Text("Configuraçoes"),onTap: (){},)
          ],
          
        ),
      ),
      body: ListView.builder(
  itemCount: agendamentos.length,
  itemBuilder: (context, index) {
    final item = agendamentos[index];

    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: const Icon(Icons.event),
        title: Text(item.descricao),
        subtitle: Text(
          "${item.data.day}/${item.data.month}/${item.data.year}",
        ),
       trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              final confirmar = await showDialog<bool>(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text("Excluir agendamento"),
                    content: const Text(
                      "Tem certeza que deseja excluir este agendamento?",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text("Cancelar"),
                      ),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text("Excluir"),
                      ),
                    ],
                  );
                },
              );

              if (confirmar == true) {
                setState(() {
                  agendamentos.removeAt(index);
                });
              }
            },
          ),
      ),
    );
  },
),
      floatingActionButton: FloatingActionButton(
        onPressed: novoAgendamento,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
