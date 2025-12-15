import '../models/estudo.dart';
import '../services/estudo_service.dart';

class EstudoController {
  final EstudoService _service = EstudoService();

  void adicionarEstudo(String materia, int horas) {
    if (materia.isEmpty || horas <= 0) {
      throw Exception('Dados inválidos');
    }

    final estudo = Estudo(materia: materia, horas: horas);
    _service.adicionar(estudo);
  }

  List<Estudo> listarEstudos() {
    return _service.listar();
  }
}