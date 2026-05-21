import 'package:flutter/material.dart';
import 'package:ofertasapp/controllers/oferta_controller.dart';

import '../controllers/oferta_controller.dart';
import '../models/oferta.dart';

class AddOfertaPage extends StatefulWidget {

  final int supermercadoId;

  final Oferta? oferta;

  const AddOfertaPage({
    super.key,
    required this.supermercadoId,
    this.oferta,
  });

  @override
  State<AddOfertaPage> createState() =>
      _AddOfertaPageState();
}

class _AddOfertaPageState
    extends State<AddOfertaPage> {

  final tituloController =
      TextEditingController();

  final descricaoController =
      TextEditingController();

  final precoController =
      TextEditingController();

  final controller =
      OfertaController();

  @override
  void initState() {

    super.initState();

    if (widget.oferta != null) {

      tituloController.text =
          widget.oferta!.titulo;

      descricaoController.text =
          widget.oferta!.descricao;

      precoController.text =
          widget.oferta!.preco.toString();
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: Text(

          widget.oferta == null
              ? 'Nova Oferta'
              : 'Editar Oferta',
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(

              controller: tituloController,

              decoration: const InputDecoration(
                labelText: 'Título',
              ),
            ),

            const SizedBox(height: 16),

            TextField(

              controller: descricaoController,

              decoration: const InputDecoration(
                labelText: 'Descrição',
              ),
            ),

            const SizedBox(height: 16),

            TextField(

              controller: precoController,

              keyboardType:
                  TextInputType.number,

              decoration: const InputDecoration(
                labelText: 'Preço',
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(

              onPressed: () async {

                if (widget.oferta == null) {

                  await controller.salvar(

                    titulo:
                        tituloController.text,

                    descricao:
                        descricaoController.text,

                    preco: double.parse(
                      precoController.text,
                    ),

                    supermercadoId:
                        widget.supermercadoId,
                  );

                } else {

                  await controller.atualizar(

                    id: widget.oferta!.id!,

                    titulo:
                        tituloController.text,

                    descricao:
                        descricaoController.text,

                    preco: double.parse(
                      precoController.text,
                    ),

                    supermercadoId:
                        widget.supermercadoId,
                  );
                }

                Navigator.pop(context);
              },

              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}