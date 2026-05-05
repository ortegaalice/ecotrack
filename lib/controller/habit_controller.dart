import 'package:flutter/material.dart';
import 'package:eco_app/model/habit_model.dart';

class HabitController extends ChangeNotifier {
  List<Habit> _habitos = [];

  List<Habit> get habitos => _habitos;

  // ================= CRUD =================

  void criarHabito(String titulo) {
    if (titulo.trim().isEmpty) return;
    _habitos.add(Habit(titulo: titulo.trim()));
    notifyListeners();
  }

  void alterarHabito(int index) {
    _habitos[index].concluido = !_habitos[index].concluido;
    notifyListeners();
  }

  void removerHabito(int index) {
    _habitos.removeAt(index);
    notifyListeners();
  }

  // ================= DASHBOARD =================

  int get totalHabitos => _habitos.length;

  int get totalHabitosConcluidos =>
      _habitos.where((h) => h.concluido).length;

  int get totalHabitosPendentes =>
      _habitos.where((h) => !h.concluido).length;

  double get porcentagemHabitosConcluidos {
    if (_habitos.isEmpty) return 0;
    return (totalHabitosConcluidos / totalHabitos) * 100;
  }

  // ================= CONFIG =================

  bool _darkMode = false;
  bool get darkMode => _darkMode;

  void toggleTheme() {
    _darkMode = !_darkMode;
    notifyListeners();
  }

  String _nomeUsuario = "Usuário";
  String get nomeUsuario => _nomeUsuario;

  void alterarNome(String nome) {
    if (nome.trim().isEmpty) return;
    _nomeUsuario = nome;
    notifyListeners();
  }
}