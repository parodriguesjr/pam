import 'package:flutter/material.dart';

import '../controllers/supermercado_controller.dart';

class AddSupermercadoPage extends StatefulWidget {
  const AddSupermercadoPage({super.key});

  @override
  State<AddSupermercadoPage> createState() =>
      _AddSupermercadoPageState();
}

class _AddSupermercadoPageState
    extends State<AddSupermercadoPage> {

  final nomeController = TextEditingController();

  final enderecoController = TextEditingController();

  final controller = SupermercadoController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Novo Supermercado'),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(

              controller: nomeController,

              decoration: const InputDecoration(
                labelText: 'Nome',
              ),
            ),

            const SizedBox(height: 16),

            TextField(

              controller: enderecoController,

              decoration: const InputDecoration(
                labelText: 'Endereço',
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(

              onPressed: () async {

                await controller.salvar(
                  nomeController.text,
                  enderecoController.text,
                );

                Navigator.pop(context);
              },

              child: const Text('Salvar'),
            )
          ],
        ),
      ),
    );
  }
}