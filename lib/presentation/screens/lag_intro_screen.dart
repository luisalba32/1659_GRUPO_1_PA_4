import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LagIntroScreen extends ConsumerWidget {
  const LagIntroScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LAG'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              '¡Hola! Soy LAG, tu guía misteriosa y perspicaz.',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              'Te acompañaré en esta aventura para que aprendas IA de forma divertida y desafiante. Cada paso traerá un reto, pero también una recompensa. ¿Listo?',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 24),
            // Botón para continuar
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).pushNamed('/world'),
        label: const Text('Continuar'),
        icon: Icon(Icons.arrow_forward),
      ),
    );
  }
}
