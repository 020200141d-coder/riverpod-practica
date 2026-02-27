import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers.dart'; // Importamos nuestros pods generados

void main() {
  // 1. ProviderScope: El contenedor maestro del estado (indispensable)
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const ArchitectureDemoScreen(),
    );
  }
}

// 2. ConsumerWidget: Reemplaza a StatelessWidget para darnos acceso al "ref"
class ArchitectureDemoScreen extends ConsumerWidget {
  const ArchitectureDemoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // LECTURA NIVEL 1: Provider Simple
    final message = ref.watch(welcomeMessageProvider);

    // LECTURA NIVEL 2: Contador
    final count = ref.watch(counterProvider);

    // LECTURA NIVEL 3: Estado Asíncrono (AsyncValue maneja loading/error/data por nosotros)
    final productsAsync = ref.watch(productListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod 3.0 Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Sección 1: Provider Simple
            Text(message),
            const SizedBox(height: 20),

            // Sección 2: Contador
            const Text("Contador (Notifier):", style: TextStyle(fontWeight: FontWeight.bold)),
            Text("$count", style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 10),

            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    ref.read(counterProvider.notifier).increment();
                  },
                  child: const Text("Incrementar"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    ref.read(counterProvider.notifier).reset();
                  },
                  child: const Text("Reset"),
                ),
              ],
            ),

            const Divider(),

            // Sección 3: Lista Asíncrona (El poder de AsyncValue)
            const Text("Productos (AsyncNotifier):", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            Expanded(
              //.when es el patrón 'Pattern Matching' para manejar los 3 estados posibles
              child: productsAsync.when(
                data: (products) => ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (ctx, index) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.shopping_bag_outlined),
                      title: Text(products[index]),
                    ),
                  ),
                ),
                // Estado de Error
                error: (err, stack) => Center(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    color: Colors.red.shade100,
                    child: Text("Error: $err", style: const TextStyle(color: Colors.red)),
                  ),
                ),
                // Estado de Carga
                loading: () => const Center(child: CircularProgressIndicator()),
              ),
            ),

          ],
        ),
      ),

      // Botón flotante para probar el AsyncNotifier
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Simulamos agregar un producto
          ref.read(productListProvider.notifier)
              .addProduct("Nuevo Item ${DateTime.now().second}");
        },
        label: const Text("Agregar Async"),
        icon: const Icon(Icons.cloud_upload),
      ),
    );
  }
}