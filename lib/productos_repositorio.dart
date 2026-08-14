import 'entrada_utils.dart';

/// Formatea un precio con separador de miles ('.') y coma decimal,
/// omitiendo los decimales cuando son ,00. Ej: 25000.0 -> "25.000",
/// 1234.5 -> "1.234,50".
String formatearPrecio(num precio) {
  final esEntero = precio == precio.roundToDouble();
  final parteEntera = precio.truncate().abs().toString();

  final buffer = StringBuffer();
  for (var i = 0; i < parteEntera.length; i++) {
    if (i > 0 && (parteEntera.length - i) % 3 == 0) buffer.write('.');
    buffer.write(parteEntera[i]);
  }

  final signo = precio < 0 ? '-' : '';
  if (esEntero) {
    return '$signo$buffer';
  }

  final decimales = precio
      .abs()
      .toStringAsFixed(2)
      .split('.')
      .last;
  return '$signo$buffer,$decimales';
}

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
      'Precio: \$${formatearPrecio(producto['precio'] as num)} | '
      'Cantidad: ${producto['cantidad']}',
    );
  }
  print('');
}

/// Pide el número de un producto y permite actualizar nombre, precio y/o
/// cantidad. Si el usuario deja un campo en blanco, se conserva el valor
/// anterior.
void actualizarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- Actualizar producto ---');
  listarProductos(productos);

  final indice = leerIndiceProducto(
    'Número del producto a actualizar: ',
    productos.length,
  );
  if (indice == null) return;

  final producto = productos[indice];

  final nombre = leerTexto(
    'Nuevo nombre (Enter para conservar "${producto['nombre']}"): ',
    permitirVacio: true,
  );
  final precio = leerPrecio(
    'Nuevo precio (Enter para conservar ${producto['precio']}): ',
    permitirVacio: true,
  );
  final cantidad = leerCantidad(
    'Nueva cantidad (Enter para conservar ${producto['cantidad']}): ',
    permitirVacio: true,
  );

  if (nombre.isNotEmpty) producto['nombre'] = nombre;
  if (precio != null) producto['precio'] = precio;
  if (cantidad != null) producto['cantidad'] = cantidad;

  print('Producto actualizado correctamente.\n');
}

/// Pide el número de un producto, confirma la acción y lo elimina de
/// [productos].
void eliminarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- Eliminar producto ---');
  listarProductos(productos);

  final indice = leerIndiceProducto(
    'Número del producto a eliminar: ',
    productos.length,
  );
  if (indice == null) return;

  final producto = productos[indice];
  final confirmar = leerConfirmacion(
    '¿Eliminar "${producto['nombre']}"? (s/n): ',
  );

  if (!confirmar) {
    print('Eliminación cancelada.\n');
    return;
  }

  productos.removeAt(indice);
  print('Producto eliminado correctamente.\n');
}
