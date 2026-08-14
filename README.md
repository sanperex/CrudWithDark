# 🛒 Taller 1 — Dart + Gitflow

Aplicación de consola desarrollada en **Dart** para gestionar el catálogo de productos de una tienda mediante un CRUD básico (**Crear, Leer, Actualizar y Eliminar**).

El proyecto fue desarrollado como parte del **Taller 1: Dart + Gitflow**, aplicando estructuras fundamentales del lenguaje Dart y buenas prácticas para el manejo de versiones con Git.

---

## 🎯 Objetivo

Desarrollar una aplicación de consola que permita administrar productos de una tienda, utilizando:

* Listas
* Mapas
* Ciclos
* Estructuras `switch-case`
* Validaciones de entrada
* Operaciones CRUD
* Git y Gitflow

---

## 🚀 Funcionalidades

La aplicación cuenta con un menú principal que permite realizar las siguientes operaciones:

### 1. Agregar producto

Permite registrar un nuevo producto solicitando:

* Nombre del producto
* Precio
* Cantidad disponible

Los datos son almacenados en una lista utilizando mapas para representar cada producto.

### 2. Listar productos

Muestra todos los productos registrados indicando:

* Número o índice del producto
* Nombre
* Precio
* Cantidad disponible

### 3. Actualizar producto

Permite seleccionar un producto mediante su número y modificar sus datos.

El usuario puede actualizar:

* Nombre
* Precio
* Cantidad disponible

Si el usuario decide no modificar alguno de los datos, este conserva su valor anterior.

### 4. Eliminar producto

Permite seleccionar un producto mediante su número y eliminarlo del catálogo.

### 5. Salir

Finaliza la ejecución del programa.

---

## 🖥️ Menú principal

Al ejecutar la aplicación se presenta un menú similar al siguiente:

```text
===== CATÁLOGO DE PRODUCTOS =====

1. Agregar producto
2. Listar productos
3. Actualizar producto
4. Eliminar producto
5. Salir

Seleccione una opción:
```

---

## 🗂️ Estructura de datos

Los productos se almacenan utilizando una **lista de mapas**.

Ejemplo:

```dart
List<Map<String, dynamic>> productos = [
  {
    'nombre': 'Teclado',
    'precio': 80000,
    'cantidad': 10,
  },
  {
    'nombre': 'Mouse',
    'precio': 45000,
    'cantidad': 15,
  },
];
```

Cada mapa representa un producto y contiene su nombre, precio y cantidad disponible.

---

## 🧠 Conceptos de Dart utilizados

Durante el desarrollo se aplicaron diferentes conceptos fundamentales de Dart:

### Listas

Se utilizan para almacenar todos los productos registrados.

```dart
List<Map<String, dynamic>> productos = [];
```

### Mapas

Se utilizan para representar la información individual de cada producto.

```dart
{
  'nombre': 'Mouse',
  'precio': 45000,
  'cantidad': 15
}
```

### Ciclos

Se utilizan para mantener el menú activo mientras el usuario no seleccione la opción de salir.

```dart
while (true) {
  // Mostrar menú y procesar opciones
}
```

### Switch-case

Se utiliza para controlar las diferentes opciones del menú.

```dart
switch (opcion) {
  case 1:
    // Agregar producto
    break;

  case 2:
    // Listar productos
    break;

  case 3:
    // Actualizar producto
    break;

  case 4:
    // Eliminar producto
    break;

  case 5:
    // Salir
    break;
}
```

### Validaciones

La aplicación controla diferentes errores de entrada, como:

* Campos vacíos.
* Valores numéricos inválidos.
* Índices fuera del rango.
* Cantidades negativas.
* Precios inválidos.

---

## ⚙️ Requisitos

Para ejecutar el proyecto se necesita tener instalado:

* [Dart SDK](https://dart.dev/get-dart)
* Git
* Un editor de código como Visual Studio Code

Se recomienda verificar la instalación ejecutando:

```bash
dart --version
```

Y:

```bash
git --version
```

---

## ▶️ Ejecución del proyecto

### 1. Clonar el repositorio

```bash
git clone URL_DEL_REPOSITORIO
```

### 2. Entrar al proyecto

```bash
cd nombre-del-proyecto
```

### 3. Ejecutar la aplicación

```bash
dart run
```

Si el proyecto utiliza un archivo principal ubicado en `bin/main.dart`, también puede ejecutarse mediante:

```bash
dart run bin/main.dart
```

---

## 🌿 Gitflow

Para el desarrollo del proyecto se utiliza una estrategia basada en **Gitflow**, separando el desarrollo de las funcionalidades mediante ramas.

### Ramas principales

```text
main
│
└── develop
     │
     ├── feature/agregar-producto
     ├── feature/listar-productos
     ├── feature/actualizar-producto
     └── feature/eliminar-producto
```

### Flujo de trabajo

1. Partir desde la rama `develop`.
2. Crear una rama `feature` para cada funcionalidad.
3. Desarrollar y probar la funcionalidad.
4. Realizar commits concretos.
5. Integrar la funcionalidad nuevamente en `develop`.
6. Una vez terminado el proyecto, integrar `develop` en `main`.

Ejemplo:

```bash
git checkout develop

git pull origin develop

git checkout -b feature/agregar-producto
```

Después de realizar los cambios:

```bash
git add .
git commit -m "feat: agregar producto"
git push origin feature/agregar-producto
```

---

## 📝 Convención de commits

Los commits deben ser claros y describir la funcionalidad desarrollada.

Ejemplos:

```text
feat: agregar producto
feat: listar productos
feat: actualizar producto
feat: eliminar producto
feat: agregar validaciones de entrada
fix: corregir validación de cantidad
```

Se busca que cada commit agrupe una funcionalidad o módulo relacionado.

---

## 📋 CRUD implementado

| Operación  | Funcionalidad        |
| ---------- | -------------------- |
| **Create** | Agregar productos    |
| **Read**   | Listar productos     |
| **Update** | Actualizar productos |
| **Delete** | Eliminar productos   |

---

## 👨‍💻 Tecnologías utilizadas

* **Dart** — Lenguaje de programación.
* **Git** — Control de versiones.
* **Gitflow** — Organización del flujo de trabajo.
* **Terminal** — Ejecución de la aplicación.

---

## 📌 Estado del proyecto

**En desarrollo — Taller 1**

El proyecto implementa las operaciones básicas de un catálogo de productos mediante una aplicación de consola desarrollada en Dart.
