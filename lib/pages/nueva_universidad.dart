import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class NuevaUniversidadPage extends StatefulWidget {
  @override
  _NuevaUniversidadPageState createState() => _NuevaUniversidadPageState();
}

class _NuevaUniversidadPageState extends State<NuevaUniversidadPage> {
  final _formKey = GlobalKey<FormState>();
  final nitController = TextEditingController();
  final nombreController = TextEditingController();
  final direccionController = TextEditingController();
  final telefonoController = TextEditingController();
  final paginaController = TextEditingController();

  final universidades = FirebaseFirestore.instance.collection('universidades');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Nueva Universidad')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nitController,
                decoration: InputDecoration(labelText: 'NIT'),
                validator: (v) => v!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: nombreController,
                decoration: InputDecoration(labelText: 'Nombre'),
                validator: (v) => v!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: direccionController,
                decoration: InputDecoration(labelText: 'Dirección'),
                validator: (v) => v!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: telefonoController,
                decoration: InputDecoration(labelText: 'Teléfono'),
                validator: (v) => v!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(
                controller: paginaController,
                decoration: InputDecoration(labelText: 'Página Web'),
                validator: (v) {
                  if (v!.isEmpty) return 'Campo obligatorio';
                  final urlRegex = RegExp(r'^(http|https):\/\/[a-zA-Z0-9\.-]+\.[a-z]{2,}$');
                  if (!urlRegex.hasMatch(v)) return 'URL no válida';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    await universidades.add({
                      'nit': nitController.text,
                      'nombre': nombreController.text,
                      'direccion': direccionController.text,
                      'telefono': telefonoController.text,
                      'pagina_web': paginaController.text,
                    });
                    Navigator.pop(context);
                  }
                },
                child: Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
