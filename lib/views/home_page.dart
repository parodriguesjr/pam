import 'package:flutter/material.dart';

import '../controllers/supermercado_controller.dart';
import '../models/supermercado.dart';
import 'add_supermercado_page.dart';
import 'oferta_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final controller = SupermercadoController();

  late Future<List<Supermercado>> supermercados;

  @override
  void initState() {
    super.initState();

    carregarDados();
  }

  void carregarDados() {
    supermercados = controller.listar();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Super Ofertas'),
      ),

      body: FutureBuilder<List<Supermercado>>(

        future: supermercados,

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
    ConnectionState.waiting) {

  return const Center(
    child: CircularProgressIndicator(),
  );
}

if (snapshot.hasError) {

  return Center(
    child: Text(
      'Erro: ${snapshot.error}',
    ),
  );
}

if (!snapshot.hasData) {

  return const Center(
    child: Text('Sem dados'),
  );
}

          final lista = snapshot.data!;

          if (lista.isEmpty) {
            return const Center(
              child: Text(
                'Nenhum supermercado cadastrado',
              ),
            );
          }

          return ListView.builder(

            itemCount: lista.length,

            itemBuilder: (context, index) {

              final supermercado = lista[index];

              return Card(

                child: ListTile(

                  title: Text(supermercado.nome),

                  subtitle: Text(supermercado.endereco),

                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                  ),

                  onTap: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OfertaPage(
                          supermercado: supermercado,
                        ),
                      ),
                    );
                  },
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
              builder: (_) => const AddSupermercadoPage(),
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