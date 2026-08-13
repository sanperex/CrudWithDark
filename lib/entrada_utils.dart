import 'dart:io';

/// Pide un texto por consola. Si [permitirVacio] es false, insiste hasta
/// recibir un valor no vacío. Si es true, un valor vacío se devuelve como
/// cadena vacía (útil para conservar el dato anterior al actualizar).
String leerTexto(String etiqueta, {bool permitirVacio = false}) {
  while (true) {
    stdout.write(etiqueta);
    final entrada = stdin.readLineSync()?.trim() ?? '';

    if (entrada.isNotEmpty || permitirVacio) {
      return entrada;
    }

    print('El valor no puede estar vacío. Intenta de nuevo.');
  }
}

/// Pide un precio (número positivo). Si [permitirVacio] es true y el
/// usuario no escribe nada, devuelve null para indicar "sin cambios".
double? leerPrecio(String etiqueta, {bool permitirVacio = false}) {
  while (true) {
    stdout.write(etiqueta);
    final entrada = stdin.readLineSync()?.trim() ?? '';

    if (entrada.isEmpty && permitirVacio) {
      return null;
    }

    final valor = double.tryParse(entrada);
    if (valor != null && valor > 0) {
      return valor;
    }

    print('Ingresa un precio válido, mayor a 0.');
  }
}

/// Pide una cantidad (entero no negativo). Si [permitirVacio] es true y el
/// usuario no escribe nada, devuelve null para indicar "sin cambios".
int? leerCantidad(String etiqueta, {bool permitirVacio = false}) {
  while (true) {
    stdout.write(etiqueta);
    final entrada = stdin.readLineSync()?.trim() ?? '';

    if (entrada.isEmpty && permitirVacio) {
      return null;
    }

    final valor = int.tryParse(entrada);
    if (valor != null && valor >= 0) {
      return valor;
    }

    print('Ingresa una cantidad válida (entero mayor o igual a 0).');
  }
}

/// Pide el número de un producto de la lista (1-based) y lo valida contra
/// el rango disponible. Devuelve el índice ya convertido a base 0.
int? leerIndiceProducto(String etiqueta, int totalProductos) {
  if (totalProductos == 0) {
    print('No hay productos registrados.');
    return null;
  }

  while (true) {
    stdout.write(etiqueta);
    final entrada = stdin.readLineSync()?.trim() ?? '';
    final numero = int.tryParse(entrada);

    if (numero == null || numero < 1 || numero > totalProductos) {
      print('Número fuera de rango. Debe estar entre 1 y $totalProductos.');
      continue;
    }

    return numero - 1;
  }
}

/// Pide una confirmación sí/no. Devuelve true solo si el usuario escribe "s".
bool leerConfirmacion(String etiqueta) {
  stdout.write(etiqueta);
  final entrada = stdin.readLineSync()?.trim().toLowerCase() ?? '';
  return entrada == 's' || entrada == 'si';
}
