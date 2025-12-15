import 'package:flutter/material.dart';
import '../controllers/estudo_controller.dart';

class CadastroMateriaView extends StatelessWidget {
  final EstudoController controller;

  CadastroMateriaView({super.key, required this.controller});

  final TextEditingController materiaController = TextEditingController();
  final TextEditingController horasController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastrar Estudo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: materiaController,
              decoration: const InputDecoration(labelText: 'Matéria'),
            ),
            TextField(
              controller: horasController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Horas'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                try {
                  controller.adicionarEstudo(
                    materiaController.text,
                    int.parse(horasController.text),
                  );
                  Navigator.pop(context);
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Dados inválidos')),
                  );
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}