import 'package:flutter/material.dart';
import '../controllers/estudo_controller.dart';
import 'cadastro_materia_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final EstudoController controller = EstudoController();

  @override
  Widget build(BuildContext context) {
    final estudos = controller.listarEstudos();

    return Scaffold(
      appBar: AppBar(title: const Text('Meus Estudos')),
      body: ListView.builder(
        itemCount: estudos.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(estudos[index].materia),
            subtitle: Text('Horas: ${estudos[index].horas}'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CadastroMateriaView(controller: controller),
            ),
          );
          setState(() {});
        },
      ),
    );
  }
}