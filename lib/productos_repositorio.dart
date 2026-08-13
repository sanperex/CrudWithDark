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

/// Muestra todos los productos con su número de índice, nombre, precio
/// y cantidad disponible.
void listarProductos(List<Map<String, dynamic>> productos) {
  print('\n--- Listado de productos ---');

  if (productos.isEmpty) {
    print('No hay productos registrados.\n');
    return;
  }

  for (var i = 0; i < productos.length; i++) {
    final producto = productos[i];
    print(
      '${i + 1}. ${producto['nombre']} | '
      'Precio: \$${producto['precio']} | '
      'Cantidad: ${producto['cantidad']}',
    );
  }
  print('');
}
