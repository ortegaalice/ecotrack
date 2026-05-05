class Habit {
  String titulo;
  bool concluido;
  DateTime dataCriacao;

  Habit({
    required this.titulo,
    this.concluido = false,
    DateTime? dataCriacao,
  }) : dataCriacao = dataCriacao ?? DateTime.now();
}