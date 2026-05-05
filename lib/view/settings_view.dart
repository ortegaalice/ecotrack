import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eco_app/controller/habit_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<HabitController>(context);
    final TextEditingController nomeInput = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Configurações"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          TextField(
            controller: nomeInput,
            decoration: InputDecoration(
              labelText: "Digite seu nome",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              suffixIcon: IconButton(
                icon: const Icon(Icons.save),
                onPressed: () {
                  controller.alterarNome(nomeInput.text);
                  nomeInput.clear();
                },
              ),
            ),
          ),

          const SizedBox(height: 20),

          SwitchListTile(
            title: const Text("Modo Escuro"),
            value: controller.darkMode,
            onChanged: (_) {
              controller.toggleTheme();
            },
          ),

          const SizedBox(height: 20),

          ListTile(
            leading: const Icon(Icons.refresh),
            title: const Text("Resetar hábitos"),
            onTap: () {
              for (int i = controller.habitos.length - 1; i >= 0; i--) {
                controller.removerHabito(i);
              }
            },
          ),
        ],
      ),
    );
  }
}