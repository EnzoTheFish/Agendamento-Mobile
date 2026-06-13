import 'package:flutter/material.dart';
import 'package:mobile_agenda/agendamento_model.dart';

class AgendamentoDialog extends StatefulWidget {
  const AgendamentoDialog({super.key});

  @override
  State<AgendamentoDialog> createState() => _AgendamentoDialogState();
}

class _AgendamentoDialogState extends State<AgendamentoDialog> {
  DateTime? dataSelecionada;

  final TextEditingController textoController = TextEditingController();

  Future<void> selecionarData() async {
    final DateTime? data = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (data != null) {
      setState(() {
        dataSelecionada = data;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Novo Agendamento"),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: selecionarData,
              child: const Text("Selecionar Data"),
            ),

            const SizedBox(height: 10),

            Text(
              dataSelecionada == null
                  ? "Nenhuma data selecionada"
                  : "${dataSelecionada!.day}/${dataSelecionada!.month}/${dataSelecionada!.year}",
            ),

            const SizedBox(height: 20),

            TextField(
              controller: textoController,
              decoration: const InputDecoration(
                labelText: "Descrição",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("Cancelar"),
        ),
         ElevatedButton(
         onPressed: () {
        if (dataSelecionada == null) {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text("Erro no Agendamento"),
                  content: const Text("Selecione uma data."),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("OK"),
                    ),
                  ],
                );
              },
            );
           return;
          }
            print(dataSelecionada);
            print(textoController.text);

            Navigator.pop(context,
            Agendamentos(
              data: dataSelecionada!,
              descricao: textoController.text,
            ));
          },
          child: const Text("Salvar"),
        ),
      ],
    );
  }
}