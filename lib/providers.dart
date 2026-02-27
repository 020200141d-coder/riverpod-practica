import 'package:riverpod_annotation/riverpod_annotation.dart';
// Parte necesaria para que el generador escriba el código sucio por nosotros
import 'package:flutter_riverpod/flutter_riverpod.dart';
part 'providers.g.dart';
// -----------------------------------------------------------------------------
// NIVEL 1: PROVEEDOR SIMPLE (Functional Provider)
// Concepto: Datos de solo lectura o calculados. Reemplaza al antiguo 'Provider'.
// -----------------------------------------------------------------------------
@riverpod
String welcomeMessage(Ref ref) {
  return "¡Bienvenido a la Arquitectura Reactiva Modern!";
}
// -----------------------------------------------------------------------------
// NIVEL 2: ESTADO SINCRÓNICO (Notifier)
// Concepto: Estado mutable simple (Contador, Switch, Filtros).
// Reemplaza a StateProvider y StateNotifier.
// -----------------------------------------------------------------------------
@riverpod
class Counter extends _$Counter {
  // 1. Método build(): Define el estado INICIAL.
  @override
  int build() {
    return 0;
  }
  // 2. Métodos (Intents): La única forma de cambiar el estado.
  void increment() {
    state++; // Mutación inmutable (crea un nuevo entero)
  }
  void reset() {
    state = 0;
  }
}

// -----------------------------------------------------------------------------
// NIVEL 3: ESTADO ASÍNCRONO + UDF (AsyncNotifier)
// Concepto: Manejo de APIs, Bases de datos y estados de carga/error automáticos.
// -----------------------------------------------------------------------------
@riverpod
class ProductList extends _$ProductList {
  // Estado inicial: Simula una carga de API
  @override
  Future<List<String>> build() async {
    // Simulamos retraso de red
    await Future.delayed(const Duration(seconds: 2));
    return ["Laptop", "Mouse"];
  }
  // MUTACIÓN (Side Effect): Agregar un producto
  Future<void> addProduct(String item) async {
    // 1. Optimistic Update o Loading state
    // Guardamos el estado previo por si falla
    final previousState = await future;
    // Ponemos la UI en modo "Cargando" mientras hacemos la operación
    state = const AsyncValue.loading();
    try {
      // 2. Efecto Secundario (Llamada a API simulada)
      await Future.delayed(const Duration(seconds: 1));
      // Simular un error aleatorio para probar la robustez
      if (item.contains("error")) throw Exception("Error al guardar en servidor");
      // 3. Generación de Nuevo Estado Inmutable
      final newList = [...previousState, item];
      // 4. Notificar a la UI (Éxito)
      state = AsyncValue.data(newList);
    } catch (error, stackTrace) {
      // 5. Manejo de Errores (Rollback o mostrar error)
      state = AsyncValue.error(error, stackTrace);
      // Opcional: Podríamos restaurar previousState aquí si quisiéramos
    }
  }
}