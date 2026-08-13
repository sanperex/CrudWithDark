import 'dart:io';

import 'package:crud_productos/productos_repositorio.dart';

void main() {
  final productos = <Map<String, dynamic>>[];
  var continuar = true;

  while (continuar) {
    _mostrarMenu();
    final opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        agregarProducto(productos);
        break;
      case '2':
        print('\n[Listar productos] Próximamente...\n');
        break;
      case '3':
        print('\n[Actualizar producto] Próximamente...\n');
        break;
      case '4':
        print('\n[Eliminar producto] Próximamente...\n');
        break;
      case '5':
        print('\nHasta luego.');
        continuar = false;
        break;
      default:
        print('\nOpción no válida. Intenta de nuevo.\n');
    }
  }
}

void _mostrarMenu() {
  print('===== Catálogo de productos =====');
  print('1. Agregar producto');
  print('2. Listar productos');
  print('3. Actualizar producto');
  print('4. Eliminar producto');
  print('5. Salir');
  stdout.write('Selecciona una opción: ');
}
