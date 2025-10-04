import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductosPage extends StatefulWidget {
  @override
  State<ProductosPage> createState() => _ProductosPageState();
}

class _ProductosPageState extends State<ProductosPage> {
  // Inicializa el cliente de Supabase
  final SupabaseClient supabase = Supabase.instance.client;
  List productos = [];

  @override
  void initState() {
    super.initState();
    // Carga los productos al iniciar la pantalla
    fetchProductos();
  }

  // Lógica de Lectura (Read)
  Future<void> fetchProductos() async {
    // Consulta todos los productos, ordenados por 'id'
    final response = await supabase.from('productos').select().order('id');
    setState(() {
      productos = response;
    });
  }

  // Lógica de Inserción (Create)
  Future<void> insertarProducto(
    String nombre,
    int cantidad,
    double precio,
  ) async {
    await supabase.from('productos').insert({
      'nombre': nombre,
      'cantidad': cantidad,
      'precio': precio,
    });
    // Recarga la lista después de la inserción
    fetchProductos();
  }

  // Lógica de Actualización (Update)
  Future<void> actualizarProducto(
    int id,
    String nombre,
    int cantidad,
    double precio,
  ) async {
    await supabase
        .from('productos')
        .update({'nombre': nombre, 'cantidad': cantidad, 'precio': precio})
        .eq('id', id); // Filtra por ID
    // Recarga la lista después de la actualización
    fetchProductos();
  }

  // Lógica de Eliminación (Delete)
  Future<void> eliminarProducto(int id) async {
    await supabase.from('productos').delete().eq('id', id);
    // Recarga la lista después de la eliminación
    fetchProductos();
  }

  // Muestra el modal para Inserción o Edición
  void mostrarModal({Map? producto}) {
    final nombreController = TextEditingController(
      text: producto?['nombre'] ?? '',
    );
    final cantidadController = TextEditingController(
      text: producto?['cantidad']?.toString() ?? '',
    );
    final precioController = TextEditingController(
      text: producto?['precio']?.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          producto == null ? 'Nuevo Producto' : 'Editar Producto',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nombreController,
              decoration: InputDecoration(labelText: 'Nombre'),
            ),
            TextField(
              controller: cantidadController,
              decoration: InputDecoration(labelText: 'Cantidad'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: precioController,
              decoration: InputDecoration(labelText: 'Precio'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              // Parseo seguro de los valores de texto
              final nombre = nombreController.text;
              final cantidad = int.tryParse(cantidadController.text) ?? 0;
              final precio = double.tryParse(precioController.text) ?? 0.0;
              
              if (producto == null) {
                // Si 'producto' es nulo, insertamos uno nuevo
                insertarProducto(nombre, cantidad, precio);
              } else {
                // Si 'producto' existe, actualizamos
                actualizarProducto(
                  producto['id'],
                  nombre,
                  cantidad,
                  precio,
                );
              }
              Navigator.pop(context); // Cierra el modal
            },
            child: Text(producto == null ? 'Insertar' : 'Actualizar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Laboratorio 07: CRUD de Productos'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: fetchProductos, // Para actualizar la lista manualmente
          ),
        ],
      ),

      // Muestra la lista de productos
      body: ListView.builder(
        itemCount: productos.length,
        itemBuilder: (context, index) {
          final producto = productos[index];
          return ListTile(
            title: Text(producto['nombre']),
            subtitle: Text(
              'Cantidad: ${producto['cantidad']}  Precio: S/. ${producto['precio']}',
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Botón de Editar
                IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: () => mostrarModal(producto: producto),
                ),
                // Botón de Eliminar
                IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () async {
                    // Muestra una confirmación antes de eliminar
                    final confirmado = await showDialog<bool>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text('¿Eliminar producto?'),
                        content: Text(
                          '¿Estás seguro de que deseas eliminar "${producto['nombre']}"?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text('Cancelar'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: Text('Eliminar'),
                          ),
                        ],
                      ),
                    );
                    if (confirmado == true) {
                      eliminarProducto(producto['id']);
                    }
                  },
                ),
              ],
            ),
          );
        },
      ),
      // Botón flotante para crear un nuevo producto
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => mostrarModal(),
      ),
    );
  }
}