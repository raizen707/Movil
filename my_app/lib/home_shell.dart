import 'package:flutter/material.dart';

import 'auth_service.dart';
import 'form.dart';
import 'historico_screen.dart';
import 'login_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final _auth = AuthService();
  int _indice = 0;
  String? _usuario;

  static const _titulos = ['Registro de Cotización', 'Histórico de Pedidos'];
  static const _pantallas = [CotizacionesScreen(), HistoricoScreen()];

  @override
  void initState() {
    super.initState();
    _cargarUsuario();
  }

  Future<void> _cargarUsuario() async {
    final usuario = await _auth.usuarioActual();
    if (!mounted) return;
    setState(() => _usuario = usuario);
  }

  Future<void> _cerrarSesion() async {
    await _auth.logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void _seleccionar(int indice) {
    setState(() => _indice = indice);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titulos[_indice])),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  _usuario ?? '',
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.assignment),
              title: const Text('Registro de Cotización'),
              selected: _indice == 0,
              onTap: () => _seleccionar(0),
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart),
              title: const Text('Histórico de Pedidos'),
              selected: _indice == 1,
              onTap: () => _seleccionar(1),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Cerrar sesión'),
              onTap: _cerrarSesion,
            ),
          ],
        ),
      ),
      body: IndexedStack(index: _indice, children: _pantallas),
    );
  }
}
