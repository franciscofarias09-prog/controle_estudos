import '../models/estudo.dart';

class EstudoService {
  final List<Estudo> _estudos = [];

  List<Estudo> listar() {
    return _estudos;
  }

  void adicionar(Estudo estudo) {
    _estudos.add(estudo);
  }
}