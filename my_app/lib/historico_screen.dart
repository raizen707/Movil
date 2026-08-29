import 'package:flutter/material.dart';

import 'vehiculos_service.dart';

class HistoricoScreen extends StatefulWidget {
  const HistoricoScreen({super.key});

  @override
  State<HistoricoScreen> createState() => _HistoricoScreenState();
}

class _HistoricoScreenState extends State<HistoricoScreen> {
  final _service = VehiculosService();
  bool _cargando = true;
  List<MapEntry<DateTime, int>> _resumen = [];
  int _total = 0;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    setState(() => _cargando = true);
    try {
      final items = await _service.getAll();
      final Map<DateTime, int> conteo = {};
      for (final item in items) {
        final fecha = DateTime(item.fecha.year, item.fecha.month, item.fecha.day);
        conteo[fecha] = (conteo[fecha] ?? 0) + 1;
      }

      final entradas = conteo.entries.toList()
        ..sort((a, b) => b.key.compareTo(a.key));

      if (!mounted) return;
      setState(() {
        _resumen = entradas;
        _total = items.length;
        _cargando = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _cargando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo cargar el histórico: $e')),
      );
    }
  }

  String _formatearFecha(DateTime fecha) {
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    return '$dia/$mes/${fecha.year}';
  }

  @override
  Widget build(BuildContext context) {
    if (_cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: _cargar,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              title: const Text('Total de pedidos registrados'),
              trailing: Text(
                '$_total',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Sumatoria de pedidos por fecha',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (_resumen.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 16),
              child: Text('No hay pedidos registrados.'),
            )
          else
            ..._resumen.map(
              (e) => Card(
                child: ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: Text(_formatearFecha(e.key)),
                  trailing: Text('${e.value} pedido(s)'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
