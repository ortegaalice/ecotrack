import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eco_app/controller/habit_controller.dart';
import 'package:eco_app/view/dashboard_view.dart';

class HabitsView extends StatefulWidget {
  const HabitsView({super.key});

  @override
  State<HabitsView> createState() => _HabitsViewState();
}

class _HabitsViewState extends State<HabitsView> {
  final TextEditingController habitInput = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<HabitController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Olá, ${controller.nomeUsuario}"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DashboardView(),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            // INPUT
            TextField(
              controller: habitInput,
              decoration: InputDecoration(
                labelText: "Digite um hábito sustentável",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    controller.criarHabito(habitInput.text);
                    habitInput.clear();
                  },
                ),
              ),
            ),

            const SizedBox(height: 10),

            // LISTA
            Expanded(
              child: controller.habitos.isEmpty
                  ? const Center(child: Text("Lista de Hábitos vazia"))
                  : ListView.builder(
                      itemCount: controller.habitos.length,
                      itemBuilder: (context, index) {
                        final habito = controller.habitos[index];

                        return Card(
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 2,
                          ),
                          child: ListTile(
                            leading: Checkbox(
                              value: habito.concluido,
                              onChanged: (_) {
                                controller.alterarHabito(index);
                              },
                            ),
                            title: Text(
                              habito.titulo,
                              style: TextStyle(
                                decoration: habito.concluido
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            subtitle: Text(
                              habito.concluido
                                  ? "Concluído"
                                  : "Pendente",
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                controller.removerHabito(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}