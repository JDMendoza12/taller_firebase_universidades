import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UniversidadesList extends StatelessWidget {
  const UniversidadesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lista de Universidades"),
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
       stream: FirebaseFirestore.instance.collection('universidades').snapshots(),

        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text(" Error al cargar datos"));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(child: Text(" No hay universidades registradas"));
          }

          return ListView.separated(
            itemCount: docs.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              final nombre = data['nombre'] ?? 'Sin nombre';
              final direccion = data['direccion'] ?? 'Sin dirección';
              final tipo = data['tipo'] ?? 'Sin tipo';

              return ListTile(
                leading: const Icon(Icons.school),
                title: Text(nombre),
                subtitle: Text("ID: ${docs[index].id}\nDirección: $direccion\nTipo: $tipo"),
                isThreeLine: true,
              );
            },
          );
        },
      ),
    );
  }
}
