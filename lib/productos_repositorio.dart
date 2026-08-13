import 'entrada_utils.dart';

/// Pide los datos de un producto nuevo y lo agrega a [productos].
/// Cada producto se representa como un mapa con las claves
/// 'nombre', 'precio' y 'cantidad'.
void agregarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- Agregar producto ---');

  final nombre = leerTexto('Nombre del producto: ');
  final precio = leerPrecio('Precio: ');
  final cantidad = leerCantidad('Cantidad disponible: ');

  productos.add({
    'nombre': nombre,
    'precio': precio,
    'cantidad': cantidad,
  });

  print('Producto "$nombre" agregado correctamente.\n');
}
