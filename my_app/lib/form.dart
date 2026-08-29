import 'package:flutter/material.dart';

import 'vehiculos.dart';
import 'vehiculos_service.dart';

class CotizacionesScreen extends StatefulWidget {
  const CotizacionesScreen({super.key});

  @override
  State<CotizacionesScreen> createState() => _CotizacionesScreenState();
}

class _CotizacionesScreenState extends State<CotizacionesScreen> {
  final _service = VehiculosService();

  final nombre = TextEditingController();
  final correo = TextEditingController();
  final telefono = TextEditingController();
  final comentario = TextEditingController();

  String marca = 'BMW';
  String modelo = 'Serie 3';
  String colorVehiculo = 'Negro';
  String transmision = 'Mecanica';
  int anio = 2026;
  bool gps = true;
  bool sunroof = true;
  bool camara = true;

  String? _editingId;
  DateTime _fecha = DateTime.now();
  List<Vehiculos> _cotizaciones = [];

  @override
  void initState() {
    super.initState();
    _cargarCotizaciones();
  }

  @override
  void dispose() {
    nombre.dispose();
    correo.dispose();
    telefono.dispose();
    comentario.dispose();
    super.dispose();
  }

  Future<void> _cargarCotizaciones() async {
    try {
      final items = await _service.getAll();
      setState(() {
        _cotizaciones = items;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo cargar las cotizaciones: $e')),
      );
    }
  }

  void _limpiarFormulario() {
    setState(() {
      _editingId = null;
      _fecha = DateTime.now();
      nombre.clear();
      correo.clear();
      telefono.clear();
      comentario.clear();
      marca = 'BMW';
      modelo = 'Serie 3';
      colorVehiculo = 'Negro';
      transmision = 'Mecanica';
      anio = 2026;
      gps = true;
      sunroof = true;
      camara = true;
    });
  }

  Future<void> _guardar() async {
    if (nombre.text.isEmpty || correo.text.isEmpty || telefono.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nombre, correo y teléfono son obligatorios')),
      );
      return;
    }

    final vehiculo = Vehiculos(
      id: _editingId ?? DateTime.now().millisecondsSinceEpoch.toString(),
      nombre: nombre.text,
      correo: correo.text,
      telefono: telefono.text,
      marca: marca,
      modelo: modelo,
      color: colorVehiculo,
      transmision: transmision,
      anio: anio,
      gps: gps,
      sunroof: sunroof,
      camara: camara,
      comentario: comentario.text,
      fecha: _fecha,
    );

    try {
      if (_editingId == null) {
        await _service.create(vehiculo);
      } else {
        await _service.update(vehiculo);
      }

      _limpiarFormulario();
      await _cargarCotizaciones();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cotización guardada correctamente')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo guardar la cotización: $e')),
      );
    }
  }

  void _editar(Vehiculos vehiculo) {
    setState(() {
      _editingId = vehiculo.id;
      nombre.text = vehiculo.nombre;
      correo.text = vehiculo.correo;
      telefono.text = vehiculo.telefono;
      comentario.text = vehiculo.comentario;
      marca = vehiculo.marca;
      modelo = vehiculo.modelo;
      colorVehiculo = vehiculo.color;
      transmision = vehiculo.transmision;
      anio = vehiculo.anio;
      gps = vehiculo.gps;
      sunroof = vehiculo.sunroof;
      camara = vehiculo.camara;
      _fecha = vehiculo.fecha;
    });
  }

  Future<void> _eliminar(String id) async {
    try {
      await _service.delete(id);
      if (_editingId == id) {
        _limpiarFormulario();
      }
      await _cargarCotizaciones();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cotización eliminada')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo eliminar la cotización: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            TextField(
              controller: nombre,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: correo,
              decoration: const InputDecoration(
                labelText: 'Correo',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: telefono,
              decoration: const InputDecoration(
                labelText: 'Teléfono',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField(
              initialValue: marca,
              decoration: const InputDecoration(
                labelText: 'Marca',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'BMW', child: Text('BMW')),
                DropdownMenuItem(value: 'Audi', child: Text('Audi')),
                DropdownMenuItem(value: 'Mercedes', child: Text('Mercedes')),
              ],
              onChanged: (value) {
                setState(() {
                  marca = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField(
              initialValue: modelo,
              decoration: const InputDecoration(
                labelText: 'Modelo',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'Serie 3', child: Text('Serie 3')),
                DropdownMenuItem(value: 'A4', child: Text('A4')),
                DropdownMenuItem(value: 'Clase C', child: Text('Clase C')),
              ],
              onChanged: (value) {
                setState(() {
                  modelo = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField(
              initialValue: colorVehiculo,
              decoration: const InputDecoration(
                labelText: 'Color',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'Negro', child: Text('Negro')),
                DropdownMenuItem(value: 'Blanco', child: Text('Blanco')),
                DropdownMenuItem(value: 'Rojo', child: Text('Rojo')),
              ],
              onChanged: (value) {
                setState(() {
                  colorVehiculo = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: comentario,
              decoration: const InputDecoration(
                labelText: 'Comentario',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 8),
            const Text('Transmisión'),
            RadioListTile<String>(
              title: const Text('Mecánica'),
              value: 'Mecanica',
              groupValue: transmision,
              onChanged: (value) {
                setState(() {
                  transmision = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Automática'),
              value: 'Automatica',
              groupValue: transmision,
              onChanged: (value) {
                setState(() {
                  transmision = value!;
                });
              },
            ),
            CheckboxListTile(
              title: const Text('GPS'),
              value: gps,
              onChanged: (value) {
                setState(() {
                  gps = value!;
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Sunroof'),
              value: sunroof,
              onChanged: (value) {
                setState(() {
                  sunroof = value!;
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Cámara'),
              value: camara,
              onChanged: (value) {
                setState(() {
                  camara = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _guardar,
                  child: Text(_editingId == null ? 'Guardar' : 'Actualizar'),
                ),
                if (_editingId != null) ...[
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: _limpiarFormulario,
                    child: const Text('Cancelar'),
                  ),
                ],
              ],
            ),
            const Divider(height: 32),
            Text(
              'Cotizaciones guardadas',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (_cotizaciones.isEmpty)
              const Text('No hay cotizaciones guardadas.')
            else
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Nombre')),
                    DataColumn(label: Text('Correo')),
                    DataColumn(label: Text('Teléfono')),
                    DataColumn(label: Text('Marca')),
                    DataColumn(label: Text('Modelo')),
                    DataColumn(label: Text('Color')),
                    DataColumn(label: Text('Transmisión')),
                    DataColumn(label: Text('Fecha')),
                    DataColumn(label: Text('Acciones')),
                  ],
                  rows: _cotizaciones
                      .map(
                        (c) => DataRow(
                          cells: [
                            DataCell(Text(c.nombre)),
                            DataCell(Text(c.correo)),
                            DataCell(Text(c.telefono)),
                            DataCell(Text(c.marca)),
                            DataCell(Text(c.modelo)),
                            DataCell(Text(c.color)),
                            DataCell(Text(c.transmision)),
                            DataCell(Text(
                              '${c.fecha.day.toString().padLeft(2, '0')}/'
                              '${c.fecha.month.toString().padLeft(2, '0')}/'
                              '${c.fecha.year}',
                            )),
                            DataCell(
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit),
                                    onPressed: () => _editar(c),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete),
                                    onPressed: () => _eliminar(c.id),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
        ],
      ),
    );
  }
}
