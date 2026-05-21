import 'package:flutter/material.dart';

import '../controllers/oferta_controller.dart';
import '../models/oferta.dart';
import '../models/supermercado.dart';
import 'add_oferta_page.dart';

class OfertaPage extends StatefulWidget {

  final Supermercado supermercado;

  const OfertaPage({
    super.key,
    required this.supermercado,
  });

  @override
  State<OfertaPage> createState() => _OfertaPageState();
}

class _OfertaPageState extends State<OfertaPage> {

  final controller = OfertaController();

  late Future<List<Oferta>> ofertas;

  @override
  void initState() {
    super.initState();

    carregarDados();
  }

  void carregarDados() {

    ofertas = controller.listar(
      widget.supermercado.id!,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(widget.supermercado.nome),
      ),

      body: FutureBuilder<List<Oferta>>(

        future: ofertas,

        builder: (context, snapshot) {

          if (!snapshot.hasData) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final lista = snapshot.data!;

          if (lista.isEmpty) {

            return const Center(
              child: Text(
                'Nenhuma oferta cadastrada',
              ),
            );
          }

          return ListView.builder(

            itemCount: lista.length,

            itemBuilder: (context, index) {

              final oferta = lista[index];

              return Card(

                child: ListTile(
                  onTap: () async {

  await Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) => AddOfertaPage(

        supermercadoId:
            widget.supermercado.id!,

        oferta: oferta,
      ),
    ),
  );

  setState(() {
    carregarDados();
  });
},

                  title: Text(oferta.titulo),

                  subtitle: Text(oferta.descricao),

                  trailing: Text(
                    'R${oferta.preco.toStringAsFixed(2)}',
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(

        child: const Icon(Icons.add),

        onPressed: () async {

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddOfertaPage(
                supermercadoId: widget.supermercado.id!,
              ),
            ),
          );

          setState(() {
            carregarDados();
          });
        },
      ),
    );
  }
}